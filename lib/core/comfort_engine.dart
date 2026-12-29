import '../models/environment_models.dart';
import 'shadow_engine.dart';

enum PawBurnRisk { safe, caution, danger }

enum TrafficLight { good, moderate, avoid }

class HourlyComfortScore {
  const HourlyComfortScore({
    required this.hour,
    required this.score,
    required this.light,
    required this.asphaltTempC,
    required this.shadedSidewalkTempC,
    required this.pawRisk,
  });

  final HourlyEnvironment hour;
  final int score;
  final TrafficLight light;
  final double asphaltTempC;
  final double shadedSidewalkTempC;
  final PawBurnRisk pawRisk;
}

class BestWindow {
  const BestWindow({
    required this.start,
    required this.end,
    required this.averageScore,
  });

  final DateTime start;
  final DateTime end;
  final int averageScore;

  String get label =>
      '${start.hour.toString().padLeft(2, '0')}:00 – ${end.hour.toString().padLeft(2, '0')}:00';
}

class ComfortEngine {
  /// Estimates sunlit dark asphalt surface temperature (°C).
  static double estimateAsphaltTempC({
    required double airTempC,
    required double cloudCover,
    required double uvIndex,
    double? shortwaveRadiationWm2,
    required double sunElevation,
  }) {
    if (sunElevation <= 5.0) {
      return airTempC + 1.0;
    }
    final double delta;
    if (shortwaveRadiationWm2 != null && shortwaveRadiationWm2 > 0) {
      delta = shortwaveRadiationWm2 / 42.0;
    } else {
      delta = uvIndex * 2.4 * (1.0 - (cloudCover.clamp(0, 100) / 130.0));
    }
    return airTempC + delta.clamp(0.0, 28.0);
  }

  static double shadedSidewalkTempC(double airTempC) => airTempC + 1.0;

  static PawBurnRisk pawBurnRisk(double asphaltTempC) {
    if (asphaltTempC >= 52.0) return PawBurnRisk.danger;
    if (asphaltTempC >= 42.0) return PawBurnRisk.caution;
    return PawBurnRisk.safe;
  }

  static TrafficLight trafficLightForScore(num score) {
    if (score >= 70) return TrafficLight.good;
    if (score >= 45) return TrafficLight.moderate;
    return TrafficLight.avoid;
  }

  static HourlyComfortScore evaluateHour(
    HourlyEnvironment h,
    ActivityMode mode, {
    required double sunElevation,
  }) {
    final asphalt = estimateAsphaltTempC(
      airTempC: h.tempC,
      cloudCover: h.cloudCover,
      uvIndex: h.uvIndex,
      shortwaveRadiationWm2: h.shortwaveRadiationWm2,
      sunElevation: sunElevation,
    );
    final shaded = shadedSidewalkTempC(h.tempC);
    final risk = pawBurnRisk(asphalt);

    // Sub-scores (0..100, higher = better comfort)
    final heatRef = h.apparentTempC;
    final thermal = _thermalScore(heatRef, mode);
    final uv = (100.0 - (h.uvIndex * 9.5)).clamp(5.0, 100.0);
    final aqi = (100.0 - (h.europeanAqi * 0.95)).clamp(5.0, 100.0);
    final pollen = h.maxPollen == null
        ? 85.0
        : (100.0 - (h.maxPollen! * 0.65)).clamp(10.0, 100.0);
    final asphaltScore = switch (risk) {
      PawBurnRisk.safe => 95.0,
      PawBurnRisk.caution => 52.0,
      PawBurnRisk.danger => 10.0,
    };

    double weighted;
    switch (mode) {
      case ActivityMode.dogWalk:
        weighted = (asphaltScore * 0.36) + (thermal * 0.28) + (aqi * 0.16) + (uv * 0.12) + (pollen * 0.08);
      case ActivityMode.run:
        weighted = (aqi * 0.34) + (thermal * 0.32) + (pollen * 0.14) + (uv * 0.14) + (asphaltScore * 0.06);
      case ActivityMode.strollerSenior:
        weighted = (thermal * 0.32) + (uv * 0.26) + (aqi * 0.24) + (pollen * 0.18);
    }

    final score = weighted.round().clamp(0, 100);
    return HourlyComfortScore(
      hour: h,
      score: score,
      light: trafficLightForScore(score),
      asphaltTempC: asphalt,
      shadedSidewalkTempC: shaded,
      pawRisk: risk,
    );
  }

  /// Finds up to 2 best contiguous 2-hour windows during waking hours (06:00–22:59).
  static List<BestWindow> findBestWindows(
    List<HourlyEnvironment> hourly,
    ActivityMode mode, {
    required double latitude,
    required double longitude,
    Duration? utcOffset,
    DateTime? notBefore,
  }) {
    if (hourly.length < 2) return const <BestWindow>[];
    final scored = hourly.map((h) {
      final sun = ShadowEngine.sunPosition(
        latitude: latitude,
        longitude: longitude,
        dateTime: h.time,
        utcOffset: utcOffset,
      );
      return evaluateHour(h, mode, sunElevation: sun.elevation);
    }).toList();

    final candidates = <BestWindow>[];
    for (int i = 0; i < scored.length - 1; i++) {
      final startHour = scored[i].hour.time.hour;
      if (startHour < 6 || startHour > 21) continue;
      // Skip windows that are already over.
      if (notBefore != null && scored[i].hour.time.add(const Duration(hours: 1)).isBefore(notBefore)) {
        continue;
      }
      final avg = ((scored[i].score + scored[i + 1].score) / 2).round();
      candidates.add(
        BestWindow(
          start: scored[i].hour.time,
          end: scored[i + 1].hour.time.add(const Duration(hours: 1)),
          averageScore: avg,
        ),
      );
    }

    if (candidates.isEmpty && notBefore == null) {
      // Fallback if only overnight hours were provided.
      for (int i = 0; i < scored.length - 1; i++) {
        final avg = ((scored[i].score + scored[i + 1].score) / 2).round();
        candidates.add(
          BestWindow(
            start: scored[i].hour.time,
            end: scored[i + 1].hour.time.add(const Duration(hours: 1)),
            averageScore: avg,
          ),
        );
      }
    }

    candidates.sort((a, b) => b.averageScore.compareTo(a.averageScore));
    final chosen = <BestWindow>[];
    for (final c in candidates) {
      final overlaps = chosen.any(
        (existing) => c.start.difference(existing.start).inHours.abs() < 3,
      );
      if (!overlaps) {
        chosen.add(c);
        if (chosen.length == 2) break;
      }
    }
    return chosen;
  }

  static double _thermalScore(double apparentC, ActivityMode mode) {
    final idealMax = switch (mode) {
      ActivityMode.dogWalk => 22.0,
      ActivityMode.run => 19.0,
      ActivityMode.strollerSenior => 24.0,
    };
    const idealMin = 10.0;
    if (apparentC >= idealMin && apparentC <= idealMax) return 100.0;
    if (apparentC > idealMax) {
      final over = apparentC - idealMax;
      return (100.0 - over * 4.8).clamp(5.0, 100.0);
    }
    final under = idealMin - apparentC;
    return (100.0 - under * 3.5).clamp(15.0, 100.0);
  }
}
