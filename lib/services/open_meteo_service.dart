import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/environment_models.dart';
import '../models/geo_models.dart';

class OpenMeteoService {
  OpenMeteoService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<EnvironmentSnapshot> fetchEnvironment({
    required double latitude,
    required double longitude,
    required String locationName,
  }) async {
    final weatherUri = Uri.https('api.open-meteo.com', '/v1/forecast', <String, String>{
      'latitude': latitude.toStringAsFixed(4),
      'longitude': longitude.toStringAsFixed(4),
      'current': 'temperature_2m,apparent_temperature,relative_humidity_2m,cloud_cover,wind_speed_10m,uv_index,shortwave_radiation',
      'hourly': 'temperature_2m,apparent_temperature,uv_index,cloud_cover,shortwave_radiation',
      'forecast_days': '2',
      'timezone': 'auto',
    });

    final airUri = Uri.https('air-quality-api.open-meteo.com', '/v1/air-quality', <String, String>{
      'latitude': latitude.toStringAsFixed(4),
      'longitude': longitude.toStringAsFixed(4),
      'current': 'european_aqi,pm2_5,pm10,nitrogen_dioxide,ozone,grass_pollen,birch_pollen,olive_pollen,ragweed_pollen,alder_pollen,mugwort_pollen',
      'hourly': 'european_aqi,pm2_5,ozone,grass_pollen,birch_pollen,olive_pollen,ragweed_pollen,alder_pollen,mugwort_pollen',
      'forecast_days': '2',
      'timezone': 'auto',
    });

    final responses = await Future.wait<http.Response>(<Future<http.Response>>[
      _client.get(weatherUri).timeout(const Duration(seconds: 10)),
      _client.get(airUri).timeout(const Duration(seconds: 10)),
    ]);

    if (responses[0].statusCode != 200) {
      throw Exception('Open-Meteo forecast HTTP ${responses[0].statusCode}');
    }
    if (responses[1].statusCode != 200) {
      throw Exception('Open-Meteo air quality HTTP ${responses[1].statusCode}');
    }

    final weatherJson = jsonDecode(responses[0].body) as Map<String, dynamic>;
    final airJson = jsonDecode(responses[1].body) as Map<String, dynamic>;

    return parseResponses(
      weatherJson: weatherJson,
      airJson: airJson,
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
    );
  }

  /// City search through Open-Meteo's free, keyless geocoding API.
  Future<List<CityPreset>> searchCities(String query, {String language = 'en'}) async {
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', <String, String>{
      'name': query,
      'count': '6',
      'language': language,
      'format': 'json',
    });
    final response = await _client.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Open-Meteo geocoding HTTP ${response.statusCode}');
    }
    final json = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    return (json['results'] as List<dynamic>? ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .where((r) => r['latitude'] is num && r['longitude'] is num && r['name'] is String)
        .map((r) => CityPreset(
              name: r['name'] as String,
              countryCode: (r['country_code'] as String?) ?? '',
              lat: (r['latitude'] as num).toDouble(),
              lon: (r['longitude'] as num).toDouble(),
            ))
        .toList();
  }

  static EnvironmentSnapshot parseResponses({
    required Map<String, dynamic> weatherJson,
    required Map<String, dynamic> airJson,
    required double latitude,
    required double longitude,
    required String locationName,
  }) {
    final wCurr = (weatherJson['current'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    final aCurr = (airJson['current'] as Map<String, dynamic>?) ?? <String, dynamic>{};

    final currentPollenValues = <double>[
      if (aCurr['grass_pollen'] is num) (aCurr['grass_pollen'] as num).toDouble(),
      if (aCurr['birch_pollen'] is num) (aCurr['birch_pollen'] as num).toDouble(),
      if (aCurr['olive_pollen'] is num) (aCurr['olive_pollen'] as num).toDouble(),
      if (aCurr['ragweed_pollen'] is num) (aCurr['ragweed_pollen'] as num).toDouble(),
      if (aCurr['alder_pollen'] is num) (aCurr['alder_pollen'] as num).toDouble(),
      if (aCurr['mugwort_pollen'] is num) (aCurr['mugwort_pollen'] as num).toDouble(),
    ];
    final currentMaxPollen = currentPollenValues.isEmpty
        ? null
        : currentPollenValues.reduce((a, b) => a > b ? a : b);

    final wHourly = (weatherJson['hourly'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    final aHourly = (airJson['hourly'] as Map<String, dynamic>?) ?? <String, dynamic>{};

    final times = (wHourly['time'] as List<dynamic>? ?? const <dynamic>[]);
    final temps = (wHourly['temperature_2m'] as List<dynamic>? ?? const <dynamic>[]);
    final apparents = (wHourly['apparent_temperature'] as List<dynamic>? ?? const <dynamic>[]);
    final uvs = (wHourly['uv_index'] as List<dynamic>? ?? const <dynamic>[]);
    final clouds = (wHourly['cloud_cover'] as List<dynamic>? ?? const <dynamic>[]);
    final rads = (wHourly['shortwave_radiation'] as List<dynamic>? ?? const <dynamic>[]);
    final aqiList = (aHourly['european_aqi'] as List<dynamic>? ?? const <dynamic>[]);
    final pm25List = (aHourly['pm2_5'] as List<dynamic>? ?? const <dynamic>[]);
    final o3List = (aHourly['ozone'] as List<dynamic>? ?? const <dynamic>[]);

    final pollenKeys = <String>[
      'grass_pollen',
      'birch_pollen',
      'olive_pollen',
      'ragweed_pollen',
      'alder_pollen',
      'mugwort_pollen',
    ];
    final pollenLists = pollenKeys
        .map((k) => (aHourly[k] as List<dynamic>? ?? const <dynamic>[]))
        .toList();

    final count = times.length < 24 ? times.length : 24;
    final hourly = <HourlyEnvironment>[];
    for (int i = 0; i < count; i++) {
      double? maxP;
      for (final pList in pollenLists) {
        if (i < pList.length && pList[i] is num) {
          final v = (pList[i] as num).toDouble();
          if (maxP == null || v > maxP) maxP = v;
        }
      }
      hourly.add(
        HourlyEnvironment(
          time: DateTime.tryParse(times[i].toString()) ?? DateTime.now().add(Duration(hours: i)),
          tempC: _at(temps, i, 22),
          apparentTempC: _at(apparents, i, _at(temps, i, 22)),
          uvIndex: _at(uvs, i, 0),
          cloudCover: _at(clouds, i, 20),
          shortwaveRadiationWm2: _optAt(rads, i),
          europeanAqi: _at(aqiList, i, 25),
          pm25: _at(pm25List, i, 8),
          ozone: _at(o3List, i, 50),
          maxPollen: maxP,
        ),
      );
    }

    return EnvironmentSnapshot(
      fetchedAt: DateTime.now(),
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      currentTempC: (wCurr['temperature_2m'] as num?)?.toDouble() ?? 22,
      currentApparentTempC: (wCurr['apparent_temperature'] as num?)?.toDouble() ??
          (wCurr['temperature_2m'] as num?)?.toDouble() ??
          22,
      currentHumidity: (wCurr['relative_humidity_2m'] as num?)?.toDouble() ?? 45,
      currentWindKmh: (wCurr['wind_speed_10m'] as num?)?.toDouble() ?? 8,
      currentCloudCover: (wCurr['cloud_cover'] as num?)?.toDouble() ?? 20,
      currentUvIndex: (wCurr['uv_index'] as num?)?.toDouble() ?? 0,
      currentShortwaveRadiationWm2: (wCurr['shortwave_radiation'] as num?)?.toDouble(),
      currentEaqi: (aCurr['european_aqi'] as num?)?.toDouble() ?? 25,
      currentPm25: (aCurr['pm2_5'] as num?)?.toDouble() ?? 8,
      currentPm10: (aCurr['pm10'] as num?)?.toDouble() ?? 15,
      currentNo2: (aCurr['nitrogen_dioxide'] as num?)?.toDouble() ?? 15,
      currentOzone: (aCurr['ozone'] as num?)?.toDouble() ?? 50,
      currentMaxPollen: currentMaxPollen,
      pollenAvailable: currentMaxPollen != null,
      hourly: hourly,
      isOfflineFallback: false,
      utcOffsetSeconds: (weatherJson['utc_offset_seconds'] as num?)?.toInt(),
    );
  }

  static double _at(List<dynamic> list, int index, double fallback) {
    if (index < list.length && list[index] is num) {
      return (list[index] as num).toDouble();
    }
    return fallback;
  }

  static double? _optAt(List<dynamic> list, int index) {
    if (index < list.length && list[index] is num) {
      return (list[index] as num).toDouble();
    }
    return null;
  }
}
