import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:umbraway/core/comfort_engine.dart';
import 'package:umbraway/core/shadow_engine.dart';
import 'package:umbraway/data/offline_sample_data.dart';
import 'package:umbraway/models/environment_models.dart';
import 'package:umbraway/models/geo_models.dart';
import 'package:umbraway/services/open_meteo_service.dart';
import 'package:umbraway/services/overpass_service.dart';
import 'package:umbraway/state/umbra_controller.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('Madrid summer solar noon is around 14:15 clock time, not 12:00', () {
    ({double azimuth, double elevation}) at(int h, int m) => ShadowEngine.sunPosition(
          latitude: 40.42,
          longitude: -3.70,
          dateTime: DateTime.utc(2026, 7, 15, h, m),
          utcOffset: const Duration(hours: 2),
        );
    expect(at(14, 20).azimuth, closeTo(180, 4));
    expect(at(12, 0).azimuth, lessThan(130));
  });

  test('Madrid midsummer sunrise and sunset match civil clock times', () {
    final day = ShadowEngine.daylightMinutes(
      latitude: 40.42,
      longitude: -3.70,
      date: DateTime.utc(2026, 6, 21),
      utcOffset: const Duration(hours: 2),
    )!;
    expect(day.sunrise, closeTo(6 * 60 + 45, 8));
    expect(day.sunset, closeTo(21 * 60 + 48, 8));
  });

  test('best windows skip the ones already over', () {
    final windows = ComfortEngine.findBestWindows(
      OfflineSampleData.sampleEnvironment(localNow: DateTime(2026, 7, 15, 17)).hourly,
      ActivityMode.dogWalk,
      latitude: 40.42,
      longitude: -3.70,
      notBefore: DateTime(2026, 7, 15, 17),
    );
    expect(windows, isNotEmpty);
    expect(windows.every((w) => w.start.hour >= 17), isTrue);
  });

  test('OSM heights: decimal comma and feet', () {
    Map<String, dynamic> way(int id, String height) => <String, dynamic>{
          'type': 'way',
          'id': id,
          'tags': <String, dynamic>{'building': 'yes', 'height': height},
          'geometry': <Map<String, double>>[
            <String, double>{'lat': 40.0 + id * 0.001, 'lon': -3.0},
            <String, double>{'lat': 40.0 + id * 0.001, 'lon': -3.001},
            <String, double>{'lat': 40.001 + id * 0.001, 'lon': -3.001},
          ],
        };
    final area = OverpassService.parseOverpassJson(
      <String, dynamic>{
        'elements': <dynamic>[way(1, '12,5'), way(2, '40 ft')],
      },
      center: const GeoPoint(40.0, -3.0),
    );
    expect(area.buildings.map((b) => b.heightMeters), <Matcher>[
      closeTo(12.5, 0.01),
      closeTo(12.19, 0.01),
    ]);
  });

  test('many benches do not crowd out the farther shelter', () {
    final area = OverpassService.parseOverpassJson(
      <String, dynamic>{
        'elements': <dynamic>[
          for (var i = 0; i < 150; i++)
            <String, dynamic>{'type': 'node', 'id': i, 'lat': 40.0, 'lon': -3.0, 'tags': <String, dynamic>{'amenity': 'bench'}},
          <String, dynamic>{'type': 'node', 'id': 999, 'lat': 40.007, 'lon': -3.0, 'tags': <String, dynamic>{'amenity': 'shelter'}},
        ],
      },
      center: const GeoPoint(40.0, -3.0),
    );
    expect(area.spots.where((s) => s.type == CoolSpotType.shelter), hasLength(1));
    expect(area.spots, hasLength(OverpassService.maxSpotsPerType + 1));
  });

  test('offline city change shows no data from the previous city', () async {
    final offline = MockClient((_) async => http.Response('', 503));
    final controller = UmbraController(
      meteoService: OpenMeteoService(client: offline),
      overpassService: OverpassService(client: offline),
    );
    await controller.initialize();
    await controller.selectLocation(const GeoPoint(31.23, 121.47), 'Shanghai');

    expect(controller.buildings, isEmpty);
    expect(controller.coolSpots, isEmpty);
    expect(controller.environment.locationName, 'Shanghai');
    expect(controller.isLiveData, isFalse);
    expect(controller.utcOffset, const Duration(hours: 8));
  });

  test('picking a second city while the first is loading keeps the second', () async {
    final gate = Completer<void>();
    final client = MockClient((req) async {
      final first = req.url.query.contains('48.8566');
      if (first) await gate.future;
      return http.Response(
        jsonEncode(<String, dynamic>{
          'current': <String, dynamic>{'temperature_2m': first ? 11 : 22},
          'utc_offset_seconds': 3600,
          'elements': <dynamic>[],
        }),
        200,
      );
    });
    final controller = UmbraController(
      meteoService: OpenMeteoService(client: client),
      overpassService: OverpassService(client: client),
    );
    final paris = controller.selectLocation(const GeoPoint(48.8566, 2.3522), 'Paris');
    final berlin = controller.selectLocation(const GeoPoint(52.52, 13.405), 'Berlin');
    await berlin;
    gate.complete();
    await paris;

    expect(controller.environment.locationName, 'Berlin');
    expect(controller.environment.currentTempC, 22);
    expect(controller.isLoading, isFalse);
  });

  test('city search parses Open-Meteo geocoding results', () async {
    final service = OpenMeteoService(
      client: MockClient((_) async => http.Response.bytes(
            utf8.encode(jsonEncode(<String, dynamic>{
              'results': <dynamic>[
                <String, dynamic>{'name': 'Málaga', 'country_code': 'ES', 'latitude': 36.72, 'longitude': -4.42},
              ],
            })),
            200,
          )),
    );
    final results = await service.searchCities('mala');
    expect(results.single.name, 'Málaga');
    expect(results.single.countryCode, 'ES');
  });
}
