import 'dart:math' as math;

import '../models/geo_models.dart';

class SidewalkShadeTip {
  const SidewalkShadeTip({
    required this.isDaylight,
    required this.ewShadedSide,
    required this.nsShadedSide,
    required this.estimatedShadePercent,
  });

  final bool isDaylight;
  /// On East–West streets, which sidewalk receives building shade ('N' or 'S').
  final String ewShadedSide;
  /// On North–South streets, which sidewalk receives building shade ('E' or 'W').
  final String nsShadedSide;
  final int estimatedShadePercent;
}

class ShadowEngine {
  static const double _metersPerDegreeLat = 111320.0;
  static const double _maxShadowMeters = 120.0;

  /// Computes solar azimuth (0 = N, 90 = E, 180 = S, 270 = W) and elevation (°).
  ///
  /// [dateTime] is read as the wall-clock time at the location. When
  /// [utcOffset] is given, it is converted to true solar time using the
  /// longitude and the equation of time. Without it, [dateTime] is taken to
  /// already be local solar time.
  static ({double azimuth, double elevation}) sunPosition({
    required double latitude,
    required double longitude,
    required DateTime dateTime,
    Duration? utcOffset,
  }) {
    // UTC arithmetic so a device DST change cannot shift the day count.
    final dayOfYear = DateTime.utc(dateTime.year, dateTime.month, dateTime.day)
            .difference(DateTime.utc(dateTime.year, 1, 1))
            .inDays +
        1;
    final latRad = _degToRad(latitude.clamp(-89.0, 89.0));
    final declRad = _degToRad(23.44 * math.sin(2.0 * math.pi * (284 + dayOfYear) / 365.0));

    var solarHours = dateTime.hour + (dateTime.minute / 60.0);
    if (utcOffset != null) {
      final b = 2.0 * math.pi * (dayOfYear - 81) / 364.0;
      final equationOfTimeMin =
          9.87 * math.sin(2 * b) - 7.53 * math.cos(b) - 1.5 * math.sin(b);
      solarHours += longitude / 15.0 - utcOffset.inMinutes / 60.0 + equationOfTimeMin / 60.0;
    }
    final hourAngleRad = _degToRad((solarHours - 12.0) * 15.0);

    final sinElev = (math.sin(latRad) * math.sin(declRad)) +
        (math.cos(latRad) * math.cos(declRad) * math.cos(hourAngleRad));
    final elevDeg = _radToDeg(math.asin(sinElev.clamp(-1.0, 1.0)));

    final east = -math.cos(declRad) * math.sin(hourAngleRad);
    final north = (math.sin(declRad) * math.cos(latRad)) -
        (math.cos(declRad) * math.sin(latRad) * math.cos(hourAngleRad));
    final azDeg = normalizeDegrees(_radToDeg(math.atan2(east, north)));

    return (azimuth: azDeg, elevation: elevDeg);
  }

  /// Projects a building footprint's cast shadow polygon along the opposite solar azimuth
  /// and wraps original + shifted vertices with a clean 2D convex hull (Andrew's monotone chain).
  static List<GeoPoint> projectBuildingShadow({
    required BuildingFootprint building,
    required double sunAzimuth,
    required double sunElevation,
  }) {
    if (sunElevation <= 1.5 || building.vertices.length < 3 || building.heightMeters <= 0) {
      return const <GeoPoint>[];
    }

    final elevRad = _degToRad(sunElevation.clamp(1.5, 89.0));
    final shadowLengthMeters = (building.heightMeters / math.tan(elevRad)).clamp(0.0, _maxShadowMeters);
    final shadowAzRad = _degToRad(normalizeDegrees(sunAzimuth + 180.0));

    final shiftNorthMeters = shadowLengthMeters * math.cos(shadowAzRad);
    final shiftEastMeters = shadowLengthMeters * math.sin(shadowAzRad);

    final refLat = building.vertices.first.lat;
    final metersPerDegreeLon =
        math.max(1000.0, _metersPerDegreeLat * math.cos(_degToRad(refLat)));

    final dLat = shiftNorthMeters / _metersPerDegreeLat;
    final dLon = shiftEastMeters / metersPerDegreeLon;

    final allPoints = <GeoPoint>[
      ...building.vertices,
      ...building.vertices.map((v) => GeoPoint(v.lat + dLat, v.lon + dLon)),
    ];

    return _convexHull(allPoints);
  }

  /// Computes simple sidewalk shade advice based on current solar geometry.
  static SidewalkShadeTip sidewalkShadeAdvice({
    required double sunAzimuth,
    required double sunElevation,
  }) {
    if (sunElevation <= 2.0) {
      return const SidewalkShadeTip(
        isDaylight: false,
        ewShadedSide: 'N',
        nsShadedSide: 'E',
        estimatedShadePercent: 100,
      );
    }

    final az = normalizeDegrees(sunAzimuth);
    // Sun in the south (90..270) casts shadows north, so the south sidewalk (nearest south buildings) stays shaded!
    final ewShaded = (az >= 90 && az <= 270) ? 'S' : 'N';
    // Sun in the east (0..180) casts shadows west, so the east sidewalk (nearest east buildings) stays shaded!
    final nsShaded = (az >= 0 && az <= 180) ? 'E' : 'W';

    final shadePct = (100 - ((sunElevation / 75.0) * 68)).round().clamp(24, 92);
    return SidewalkShadeTip(
      isDaylight: true,
      ewShadedSide: ewShaded,
      nsShadedSide: nsShaded,
      estimatedShadePercent: shadePct,
    );
  }

  /// First and last minute of the day with the sun above the horizon, or null
  /// during polar day/night.
  static ({int sunrise, int sunset})? daylightMinutes({
    required double latitude,
    required double longitude,
    required DateTime date,
    Duration? utcOffset,
  }) {
    int? first;
    int? last;
    for (var m = 0; m < 24 * 60; m += 2) {
      final sun = sunPosition(
        latitude: latitude,
        longitude: longitude,
        dateTime: DateTime.utc(date.year, date.month, date.day, m ~/ 60, m % 60),
        utcOffset: utcOffset,
      );
      if (sun.elevation > -0.83) {
        first ??= m;
        last = m;
      }
    }
    if (first == null || (first == 0 && last == 24 * 60 - 2)) return null;
    return (sunrise: first, sunset: last!);
  }

  static double normalizeDegrees(double deg) {
    final mod = deg % 360.0;
    return mod < 0 ? mod + 360.0 : mod;
  }

  static List<GeoPoint> _convexHull(List<GeoPoint> points) {
    if (points.length <= 3) return points;
    final sorted = List<GeoPoint>.from(points)
      ..sort((a, b) {
        final cmp = a.lon.compareTo(b.lon);
        return cmp != 0 ? cmp : a.lat.compareTo(b.lat);
      });

    double cross(GeoPoint o, GeoPoint a, GeoPoint b) =>
        (a.lon - o.lon) * (b.lat - o.lat) - (a.lat - o.lat) * (b.lon - o.lon);

    final lower = <GeoPoint>[];
    for (final p in sorted) {
      while (lower.length >= 2 && cross(lower[lower.length - 2], lower.last, p) <= 0) {
        lower.removeLast();
      }
      lower.add(p);
    }

    final upper = <GeoPoint>[];
    for (final p in sorted.reversed) {
      while (upper.length >= 2 && cross(upper[upper.length - 2], upper.last, p) <= 0) {
        upper.removeLast();
      }
      upper.add(p);
    }

    lower.removeLast();
    upper.removeLast();
    return <GeoPoint>[...lower, ...upper];
  }

  static double _degToRad(double deg) => deg * math.pi / 180.0;
  static double _radToDeg(double rad) => rad * 180.0 / math.pi;
}
