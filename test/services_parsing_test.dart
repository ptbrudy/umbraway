import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:umbraway/models/geo_models.dart';
import 'package:umbraway/services/open_meteo_service.dart';
import 'package:umbraway/services/overpass_service.dart';

void main() {
  test('OpenMeteoService parses forecast, AQI, and handles nullable pollen outside Europe', () async {
    final mockClient = MockClient((req) async {
      if (req.url.host.contains('air-quality')) {
        return http.Response(
          jsonEncode(<String, dynamic>{
            'current': <String, dynamic>{
              'european_aqi': 32,
              'pm2_5': 9.4,
              'pm10': 18.0,
              'nitrogen_dioxide': 21.0,
              'ozone': 62.0,
              'grass_pollen': null,
              'birch_pollen': null,
            },
            'hourly': <String, dynamic>{
              'european_aqi': <double>[32, 35],
              'pm2_5': <double>[9.4, 10.0],
              'ozone': <double>[62.0, 60.0],
            },
          }),
          200,
        );
      }
      return http.Response(
        jsonEncode(<String, dynamic>{
          'current': <String, dynamic>{
            'temperature_2m': 29.5,
            'apparent_temperature': 31.2,
            'relative_humidity_2m': 42,
            'cloud_cover': 10,
            'wind_speed_10m': 12.0,
            'uv_index': 7.5,
            'shortwave_radiation': 720.0,
          },
          'hourly': <String, dynamic>{
            'time': <String>['2026-07-01T12:00', '2026-07-01T13:00'],
            'temperature_2m': <double>[29.5, 31.0],
            'apparent_temperature': <double>[31.2, 33.0],
            'uv_index': <double>[7.5, 8.2],
            'cloud_cover': <double>[10, 15],
            'shortwave_radiation': <double>[720, 780],
          },
        }),
        200,
      );
    });

    final service = OpenMeteoService(client: mockClient);
    final env = await service.fetchEnvironment(
      latitude: -23.55,
      longitude: -46.63,
      locationName: 'São Paulo',
    );

    expect(env.isOfflineFallback, isFalse);
    expect(env.pollenAvailable, isFalse);
    expect(env.currentMaxPollen, isNull);
    expect(env.currentTempC, 29.5);
    expect(env.currentEaqi, 32);
    expect(env.hourly.length, 2);
  });

  test('OverpassService parses building levels height fallback and cool spots', () async {
    final mockClient = MockClient((req) async {
      return http.Response(
        jsonEncode(<String, dynamic>{
          'elements': <Map<String, dynamic>>[
            <String, dynamic>{
              'type': 'way',
              'id': 101,
              'tags': <String, dynamic>{'building': 'yes', 'building:levels': '5'},
              'geometry': <Map<String, double>>[
                <String, double>{'lat': 40.4200, 'lon': -3.6850},
                <String, double>{'lat': 40.4200, 'lon': -3.6845},
                <String, double>{'lat': 40.4203, 'lon': -3.6845},
              ],
            },
            <String, dynamic>{
              'type': 'node',
              'id': 202,
              'lat': 40.4201,
              'lon': -3.6849,
              'tags': <String, dynamic>{'amenity': 'drinking_water', 'name': 'Fuente Central'},
            },
            <String, dynamic>{
              'type': 'way',
              'id': 303,
              'center': <String, double>{'lat': 40.4206, 'lon': -3.6842},
              'tags': <String, dynamic>{'leisure': 'park', 'name': 'Parque Sur'},
            },
          ],
        }),
        200,
      );
    });

    final service = OverpassService(client: mockClient);
    final result = await service.fetchArea(latitude: 40.4201, longitude: -3.6848);

    expect(result.buildings.length, 1);
    expect(result.buildings.first.heightMeters, closeTo(16.0, 0.01));
    expect(result.spots.length, 2);
    expect(result.spots.any((s) => s.type == CoolSpotType.fountain), isTrue);
    expect(result.spots.any((s) => s.type == CoolSpotType.park), isTrue);
  });
}
