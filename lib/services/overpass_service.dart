import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/geo_models.dart';

class OverpassService {
  OverpassService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const List<String> _endpoints = <String>[
    'https://overpass-api.de/api/interpreter',
    'https://overpass.kumi.systems/api/interpreter',
  ];

  static const int maxBuildings = 180;
  /// Per type, so plentiful benches cannot crowd out fountains or shelters.
  static const int maxSpotsPerType = 40;

  Future<({List<BuildingFootprint> buildings, List<CoolSpot> spots})> fetchArea({
    required double latitude,
    required double longitude,
  }) async {
    final query = '''
[out:json][timeout:12];
way["building"](around:300,$latitude,$longitude);
out geom 300;
(
  node["amenity"="drinking_water"](around:850,$latitude,$longitude);
  node["amenity"="bench"](around:600,$latitude,$longitude);
  node["amenity"="shelter"](around:850,$latitude,$longitude);
  node["amenity"="toilets"](around:850,$latitude,$longitude);
  nwr["leisure"="park"](around:850,$latitude,$longitude);
);
out center 250;
''';

    Object? lastError;
    for (final endpoint in _endpoints) {
      try {
        final response = await _client
            .post(
              Uri.parse(endpoint),
              headers: const <String, String>{
                'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
                'User-Agent': 'UmbraWay/1.0 (https://github.com/ptbrudy/umbraway)',
              },
              body: 'data=${Uri.encodeQueryComponent(query)}',
            )
            .timeout(const Duration(seconds: 12));

        if (response.statusCode == 200) {
          final jsonMap = jsonDecode(response.body) as Map<String, dynamic>;
          return parseOverpassJson(
            jsonMap,
            center: GeoPoint(latitude, longitude),
          );
        }
        lastError = Exception('Overpass HTTP ${response.statusCode}');
      } catch (e) {
        lastError = e;
      }
    }
    throw lastError ?? Exception('Overpass unreachable');
  }

  static ({List<BuildingFootprint> buildings, List<CoolSpot> spots}) parseOverpassJson(
    Map<String, dynamic> jsonMap, {
    required GeoPoint center,
  }) {
    final elements = (jsonMap['elements'] as List<dynamic>? ?? const <dynamic>[]);
    final buildings = <BuildingFootprint>[];
    final spots = <CoolSpot>[];

    for (final item in elements) {
      if (item is! Map<String, dynamic>) continue;
      final tags = (item['tags'] as Map<String, dynamic>?) ?? const <String, dynamic>{};
      final id = '${item['type']}_${item['id']}';

      if (tags.containsKey('building') && item['geometry'] is List) {
        final geom = (item['geometry'] as List<dynamic>)
            .whereType<Map<dynamic, dynamic>>()
            .map((pt) => GeoPoint(
                  (pt['lat'] as num).toDouble(),
                  (pt['lon'] as num).toDouble(),
                ))
            .toList();
        if (geom.length >= 3) {
          buildings.add(
            BuildingFootprint(
              id: id,
              vertices: geom,
              heightMeters: _parseHeight(tags),
            ),
          );
        }
        continue;
      }

      CoolSpotType? spotType;
      final amenity = tags['amenity']?.toString();
      if (amenity == 'drinking_water') {
        spotType = CoolSpotType.fountain;
      } else if (amenity == 'bench') {
        spotType = CoolSpotType.bench;
      } else if (amenity == 'shelter') {
        spotType = CoolSpotType.shelter;
      } else if (amenity == 'toilets') {
        spotType = CoolSpotType.toilet;
      } else if (tags['leisure']?.toString() == 'park') {
        spotType = CoolSpotType.park;
      }

      if (spotType != null) {
        double? lat;
        double? lon;
        if (item['lat'] is num && item['lon'] is num) {
          lat = (item['lat'] as num).toDouble();
          lon = (item['lon'] as num).toDouble();
        } else if (item['center'] is Map) {
          final c = item['center'] as Map<dynamic, dynamic>;
          lat = (c['lat'] as num?)?.toDouble();
          lon = (c['lon'] as num?)?.toDouble();
        }
        if (lat != null && lon != null) {
          spots.add(
            CoolSpot(
              id: id,
              name: (tags['name']?.toString() ?? '').trim(),
              type: spotType,
              position: GeoPoint(lat, lon),
            ),
          );
        }
      }
    }

    buildings.sort((a, b) => a.vertices.first
        .distanceMetersTo(center)
        .compareTo(b.vertices.first.distanceMetersTo(center)));
    spots.sort((a, b) => a.position
        .distanceMetersTo(center)
        .compareTo(b.position.distanceMetersTo(center)));

    return (
      buildings: buildings.take(maxBuildings).toList(),
      spots: _capPerType(spots),
    );
  }

  static List<CoolSpot> _capPerType(List<CoolSpot> sorted) {
    final counts = <CoolSpotType, int>{};
    return sorted
        .where((s) => (counts[s.type] = (counts[s.type] ?? 0) + 1) <= maxSpotsPerType)
        .toList();
  }

  static double _parseHeight(Map<String, dynamic> tags) {
    // OSM heights come as "12", "12.5", "12,5", "12 m" or "40 ft".
    final rawHeight = tags['height']?.toString().trim().toLowerCase();
    if (rawHeight != null) {
      final match = RegExp(r"^(\d+(?:[.,]\d+)?)\s*(m|ft|')?").firstMatch(rawHeight);
      if (match != null) {
        var parsed = double.parse(match.group(1)!.replaceAll(',', '.'));
        if (match.group(2) == 'ft' || match.group(2) == "'") parsed *= 0.3048;
        if (parsed > 2.0 && parsed < 250.0) return parsed;
      }
    }
    final rawLevels = tags['building:levels']?.toString();
    if (rawLevels != null) {
      final levels = double.tryParse(rawLevels);
      if (levels != null && levels >= 1 && levels < 80) {
        return levels * 3.2;
      }
    }
    return 12.0;
  }
}
