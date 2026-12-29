import 'dart:math' as math;

class GeoPoint {
  const GeoPoint(this.lat, this.lon);

  final double lat;
  final double lon;

  double distanceMetersTo(GeoPoint other) {
    const earthRadius = 6371000.0;
    final dLat = _rad(other.lat - lat);
    final dLon = _rad(other.lon - lon);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_rad(lat)) *
            math.cos(_rad(other.lat)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  static double _rad(double deg) => deg * math.pi / 180.0;

  Map<String, dynamic> toJson() => <String, dynamic>{'lat': lat, 'lon': lon};

  factory GeoPoint.fromJson(Map<String, dynamic> json) => GeoPoint(
        (json['lat'] as num).toDouble(),
        (json['lon'] as num).toDouble(),
      );
}

class BuildingFootprint {
  const BuildingFootprint({
    required this.id,
    required this.vertices,
    required this.heightMeters,
  });

  final String id;
  final List<GeoPoint> vertices;
  final double heightMeters;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'vertices': vertices.map((v) => v.toJson()).toList(),
        'heightMeters': heightMeters,
      };

  factory BuildingFootprint.fromJson(Map<String, dynamic> json) {
    final raw = json['vertices'] as List<dynamic>? ?? const <dynamic>[];
    return BuildingFootprint(
      id: json['id'] as String,
      heightMeters: (json['heightMeters'] as num?)?.toDouble() ?? 12.0,
      vertices: raw
          .whereType<Map<dynamic, dynamic>>()
          .map((m) => GeoPoint.fromJson(m.map((k, v) => MapEntry(k.toString(), v))))
          .toList(),
    );
  }
}

enum CoolSpotType {
  fountain,
  park,
  bench,
  shelter,
  toilet;

  static CoolSpotType fromName(String? value) {
    return CoolSpotType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => CoolSpotType.fountain,
    );
  }
}

class CoolSpot {
  const CoolSpot({
    required this.id,
    required this.name,
    required this.type,
    required this.position,
  });

  final String id;
  final String name;
  final CoolSpotType type;
  final GeoPoint position;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'type': type.name,
        'position': position.toJson(),
      };

  factory CoolSpot.fromJson(Map<String, dynamic> json) {
    final posRaw = json['position'] as Map<dynamic, dynamic>;
    return CoolSpot(
      id: json['id'] as String,
      name: (json['name'] as String?) ?? '',
      type: CoolSpotType.fromName(json['type'] as String?),
      position: GeoPoint.fromJson(posRaw.map((k, v) => MapEntry(k.toString(), v))),
    );
  }
}

class CityPreset {
  const CityPreset({
    required this.name,
    required this.countryCode,
    required this.lat,
    required this.lon,
  });

  final String name;
  final String countryCode;
  final double lat;
  final double lon;

  GeoPoint get center => GeoPoint(lat, lon);
}

const List<CityPreset> kCityPresets = <CityPreset>[
  CityPreset(name: 'Madrid', countryCode: 'ES', lat: 40.4215, lon: -3.6850),
  CityPreset(name: 'Barcelona', countryCode: 'ES', lat: 41.3874, lon: 2.1686),
  CityPreset(name: 'Sevilla', countryCode: 'ES', lat: 37.3891, lon: -5.9845),
  CityPreset(name: 'Valencia', countryCode: 'ES', lat: 39.4699, lon: -0.3763),
  CityPreset(name: 'Paris', countryCode: 'FR', lat: 48.8566, lon: 2.3522),
  CityPreset(name: 'London', countryCode: 'GB', lat: 51.5072, lon: -0.1276),
  CityPreset(name: 'Berlin', countryCode: 'DE', lat: 52.5200, lon: 13.4050),
  CityPreset(name: 'Milan', countryCode: 'IT', lat: 45.4642, lon: 9.1900),
  CityPreset(name: 'Rome', countryCode: 'IT', lat: 41.9028, lon: 12.4964),
  CityPreset(name: 'Lisbon', countryCode: 'PT', lat: 38.7223, lon: -9.1393),
  CityPreset(name: 'São Paulo', countryCode: 'BR', lat: -23.5505, lon: -46.6333),
  CityPreset(name: 'Buenos Aires', countryCode: 'AR', lat: -34.6037, lon: -58.3816),
  CityPreset(name: 'Shanghai', countryCode: 'CN', lat: 31.2304, lon: 121.4737),
  CityPreset(name: 'Beijing', countryCode: 'CN', lat: 39.9042, lon: 116.4074),
  CityPreset(name: 'Mumbai', countryCode: 'IN', lat: 19.0760, lon: 72.8777),
  CityPreset(name: 'New Delhi', countryCode: 'IN', lat: 28.6139, lon: 77.2090),
];
