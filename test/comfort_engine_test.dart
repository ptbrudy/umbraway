import 'package:flutter_test/flutter_test.dart';
import 'package:umbraway/core/comfort_engine.dart';
import 'package:umbraway/models/environment_models.dart';

void main() {
  group('ComfortEngine', () {
    test('detects paw burn danger on hot sunlit asphalt while shaded stays safe', () {
      final sunlit = ComfortEngine.estimateAsphaltTempC(
        airTempC: 35,
        cloudCover: 5,
        uvIndex: 9,
        shortwaveRadiationWm2: 880,
        sunElevation: 62,
      );
      final shaded = ComfortEngine.shadedSidewalkTempC(35);

      expect(sunlit, greaterThan(52));
      expect(ComfortEngine.pawBurnRisk(sunlit), PawBurnRisk.danger);
      expect(ComfortEngine.pawBurnRisk(shaded), PawBurnRisk.safe);
    });

    test('run mode penalizes poor air quality more heavily than dog walk', () {
      final pollutedCool = HourlyEnvironment(
        time: DateTime(2026, 7, 1, 9, 0),
        tempC: 20,
        apparentTempC: 20,
        uvIndex: 3,
        cloudCover: 20,
        shortwaveRadiationWm2: 200,
        europeanAqi: 85,
        pm25: 45,
        ozone: 110,
        maxPollen: 10,
      );

      final runEval = ComfortEngine.evaluateHour(pollutedCool, ActivityMode.run, sunElevation: 30);
      final dogEval = ComfortEngine.evaluateHour(pollutedCool, ActivityMode.dogWalk, sunElevation: 30);

      expect(runEval.score, lessThan(dogEval.score));
    });

    test('findBestWindows favors cooler morning/evening over blazing midday', () {
      final today = DateTime(2026, 7, 15);
      final hourly = List<HourlyEnvironment>.generate(24, (h) {
        final hotMidday = h >= 12 && h <= 17;
        return HourlyEnvironment(
          time: today.add(Duration(hours: h)),
          tempC: hotMidday ? 36 : 20,
          apparentTempC: hotMidday ? 39 : 20,
          uvIndex: hotMidday ? 9.5 : 1.5,
          cloudCover: 10,
          shortwaveRadiationWm2: hotMidday ? 900 : 120,
          europeanAqi: 20,
          pm25: 6,
          ozone: 45,
          maxPollen: 10,
        );
      });

      final windows = ComfortEngine.findBestWindows(
        hourly,
        ActivityMode.dogWalk,
        latitude: 40.42,
        longitude: -3.68,
      );
      expect(windows, isNotEmpty);
      for (final w in windows) {
        expect(w.start.hour < 12 || w.start.hour >= 18, isTrue);
      }
    });
  });
}
