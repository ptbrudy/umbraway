import 'package:flutter_test/flutter_test.dart';
import 'package:umbraway/core/shadow_engine.dart';
import 'package:umbraway/models/geo_models.dart';

void main() {
  final sampleBlock = BuildingFootprint(
    id: 'b1',
    heightMeters: 20,
    vertices: const <GeoPoint>[
      GeoPoint(40.4200, -3.6850),
      GeoPoint(40.4200, -3.6845),
      GeoPoint(40.4203, -3.6845),
      GeoPoint(40.4203, -3.6850),
    ],
  );

  group('ShadowEngine', () {
    test('Northern hemisphere noon sun is south and projects shadow north', () {
      final sun = ShadowEngine.sunPosition(
        latitude: 40.42,
        longitude: -3.68,
        dateTime: DateTime(2026, 6, 21, 12, 0),
      );
      expect(sun.elevation, greaterThan(60));
      expect(sun.azimuth, inInclusiveRange(165, 195));

      final hull = ShadowEngine.projectBuildingShadow(
        building: sampleBlock,
        sunAzimuth: sun.azimuth,
        sunElevation: sun.elevation,
      );
      final maxLat = hull.map((p) => p.lat).reduce((a, b) => a > b ? a : b);
      expect(maxLat, greaterThan(40.4203));
      expect(hull.length, greaterThanOrEqualTo(4));
    });

    test('Southern hemisphere noon sun is north and projects shadow south', () {
      final sun = ShadowEngine.sunPosition(
        latitude: -34.60,
        longitude: -58.38,
        dateTime: DateTime(2026, 12, 21, 12, 0),
      );
      expect(sun.elevation, greaterThan(60));
      expect(sun.azimuth < 15 || sun.azimuth > 345, isTrue);

      final hull = ShadowEngine.projectBuildingShadow(
        building: sampleBlock,
        sunAzimuth: sun.azimuth,
        sunElevation: sun.elevation,
      );
      final minLat = hull.map((p) => p.lat).reduce((a, b) => a < b ? a : b);
      expect(minLat, lessThan(40.4200));
    });

    test('Low sun casts longer shadows than high sun and night returns empty', () {
      final highHull = ShadowEngine.projectBuildingShadow(
        building: sampleBlock,
        sunAzimuth: 180,
        sunElevation: 65,
      );
      final lowHull = ShadowEngine.projectBuildingShadow(
        building: sampleBlock,
        sunAzimuth: 180,
        sunElevation: 18,
      );
      final highSpan = highHull.map((p) => p.lat).reduce((a, b) => a > b ? a : b) - 40.4203;
      final lowSpan = lowHull.map((p) => p.lat).reduce((a, b) => a > b ? a : b) - 40.4203;
      expect(lowSpan, greaterThan(highSpan * 2.5));

      final nightHull = ShadowEngine.projectBuildingShadow(
        building: sampleBlock,
        sunAzimuth: 300,
        sunElevation: -5,
      );
      expect(nightHull, isEmpty);
    });

    test('Sidewalk shade advice highlights daylight shaded sides', () {
      final tip = ShadowEngine.sidewalkShadeAdvice(sunAzimuth: 140, sunElevation: 45);
      expect(tip.isDaylight, isTrue);
      expect(tip.ewShadedSide, 'S');
      expect(tip.nsShadedSide, 'E');
      expect(tip.estimatedShadePercent, inInclusiveRange(24, 92));
    });
  });
}
