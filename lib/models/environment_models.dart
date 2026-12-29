import 'package:material_ui/material_ui.dart';

enum ActivityMode {
  dogWalk,
  run,
  strollerSenior;

  static ActivityMode fromName(String? value) {
    return ActivityMode.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ActivityMode.dogWalk,
    );
  }
}

class HourlyEnvironment {
  const HourlyEnvironment({
    required this.time,
    required this.tempC,
    required this.apparentTempC,
    required this.uvIndex,
    required this.cloudCover,
    this.shortwaveRadiationWm2,
    required this.europeanAqi,
    required this.pm25,
    required this.ozone,
    this.maxPollen,
  });

  final DateTime time;
  final double tempC;
  final double apparentTempC;
  final double uvIndex;
  final double cloudCover;
  final double? shortwaveRadiationWm2;
  final double europeanAqi;
  final double pm25;
  final double ozone;
  final double? maxPollen;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'time': time.toIso8601String(),
        'tempC': tempC,
        'apparentTempC': apparentTempC,
        'uvIndex': uvIndex,
        'cloudCover': cloudCover,
        'shortwaveRadiationWm2': shortwaveRadiationWm2,
        'europeanAqi': europeanAqi,
        'pm25': pm25,
        'ozone': ozone,
        'maxPollen': maxPollen,
      };

  factory HourlyEnvironment.fromJson(Map<String, dynamic> json) => HourlyEnvironment(
        time: DateTime.tryParse((json['time'] as String?) ?? '') ?? DateTime.now(),
        tempC: (json['tempC'] as num?)?.toDouble() ?? 24,
        apparentTempC: (json['apparentTempC'] as num?)?.toDouble() ?? 24,
        uvIndex: (json['uvIndex'] as num?)?.toDouble() ?? 0,
        cloudCover: (json['cloudCover'] as num?)?.toDouble() ?? 20,
        shortwaveRadiationWm2: (json['shortwaveRadiationWm2'] as num?)?.toDouble(),
        europeanAqi: (json['europeanAqi'] as num?)?.toDouble() ?? 25,
        pm25: (json['pm25'] as num?)?.toDouble() ?? 8,
        ozone: (json['ozone'] as num?)?.toDouble() ?? 50,
        maxPollen: (json['maxPollen'] as num?)?.toDouble(),
      );
}

class EnvironmentSnapshot {
  const EnvironmentSnapshot({
    required this.fetchedAt,
    required this.latitude,
    required this.longitude,
    required this.locationName,
    required this.currentTempC,
    required this.currentApparentTempC,
    required this.currentHumidity,
    required this.currentWindKmh,
    required this.currentCloudCover,
    required this.currentUvIndex,
    this.currentShortwaveRadiationWm2,
    required this.currentEaqi,
    required this.currentPm25,
    required this.currentPm10,
    required this.currentNo2,
    required this.currentOzone,
    this.currentMaxPollen,
    required this.pollenAvailable,
    required this.hourly,
    this.isOfflineFallback = false,
    this.utcOffsetSeconds,
  });

  final DateTime fetchedAt;
  final double latitude;
  final double longitude;
  final String locationName;
  final double currentTempC;
  final double currentApparentTempC;
  final double currentHumidity;
  final double currentWindKmh;
  final double currentCloudCover;
  final double currentUvIndex;
  final double? currentShortwaveRadiationWm2;
  final double currentEaqi;
  final double currentPm25;
  final double currentPm10;
  final double currentNo2;
  final double currentOzone;
  final double? currentMaxPollen;
  final bool pollenAvailable;
  final List<HourlyEnvironment> hourly;
  final bool isOfflineFallback;

  /// Offset of the location's clock from UTC, as reported by Open-Meteo.
  final int? utcOffsetSeconds;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'fetchedAt': fetchedAt.toIso8601String(),
        'latitude': latitude,
        'longitude': longitude,
        'locationName': locationName,
        'currentTempC': currentTempC,
        'currentApparentTempC': currentApparentTempC,
        'currentHumidity': currentHumidity,
        'currentWindKmh': currentWindKmh,
        'currentCloudCover': currentCloudCover,
        'currentUvIndex': currentUvIndex,
        'currentShortwaveRadiationWm2': currentShortwaveRadiationWm2,
        'currentEaqi': currentEaqi,
        'currentPm25': currentPm25,
        'currentPm10': currentPm10,
        'currentNo2': currentNo2,
        'currentOzone': currentOzone,
        'currentMaxPollen': currentMaxPollen,
        'pollenAvailable': pollenAvailable,
        'hourly': hourly.map((h) => h.toJson()).toList(),
        'isOfflineFallback': isOfflineFallback,
        'utcOffsetSeconds': utcOffsetSeconds,
      };

  factory EnvironmentSnapshot.fromJson(Map<String, dynamic> json) {
    final rawHourly = json['hourly'] as List<dynamic>? ?? const <dynamic>[];
    return EnvironmentSnapshot(
      fetchedAt: DateTime.tryParse((json['fetchedAt'] as String?) ?? '') ?? DateTime.now(),
      latitude: (json['latitude'] as num?)?.toDouble() ?? 40.4215,
      longitude: (json['longitude'] as num?)?.toDouble() ?? -3.6850,
      locationName: (json['locationName'] as String?) ?? 'Madrid',
      currentTempC: (json['currentTempC'] as num?)?.toDouble() ?? 24,
      currentApparentTempC: (json['currentApparentTempC'] as num?)?.toDouble() ?? 24,
      currentHumidity: (json['currentHumidity'] as num?)?.toDouble() ?? 45,
      currentWindKmh: (json['currentWindKmh'] as num?)?.toDouble() ?? 10,
      currentCloudCover: (json['currentCloudCover'] as num?)?.toDouble() ?? 15,
      currentUvIndex: (json['currentUvIndex'] as num?)?.toDouble() ?? 0,
      currentShortwaveRadiationWm2: (json['currentShortwaveRadiationWm2'] as num?)?.toDouble(),
      currentEaqi: (json['currentEaqi'] as num?)?.toDouble() ?? 25,
      currentPm25: (json['currentPm25'] as num?)?.toDouble() ?? 8,
      currentPm10: (json['currentPm10'] as num?)?.toDouble() ?? 16,
      currentNo2: (json['currentNo2'] as num?)?.toDouble() ?? 18,
      currentOzone: (json['currentOzone'] as num?)?.toDouble() ?? 52,
      currentMaxPollen: (json['currentMaxPollen'] as num?)?.toDouble(),
      pollenAvailable: (json['pollenAvailable'] as bool?) ?? false,
      isOfflineFallback: (json['isOfflineFallback'] as bool?) ?? false,
      utcOffsetSeconds: (json['utcOffsetSeconds'] as num?)?.toInt(),
      hourly: rawHourly
          .whereType<Map<dynamic, dynamic>>()
          .map((m) => HourlyEnvironment.fromJson(m.map((k, v) => MapEntry(k.toString(), v))))
          .toList(),
    );
  }
}

class UmbraSettings {
  const UmbraSettings({
    this.localeCode,
    this.themeMode = ThemeMode.system,
    this.useFahrenheit = false,
    this.useImperialDistance = false,
    this.selectedMode = ActivityMode.dogWalk,
    this.lastLat = 40.4215,
    this.lastLon = -3.6850,
    this.lastCityName = 'Madrid',
  });

  final String? localeCode;
  final ThemeMode themeMode;
  final bool useFahrenheit;
  final bool useImperialDistance;
  final ActivityMode selectedMode;
  final double lastLat;
  final double lastLon;
  final String lastCityName;

  Locale? get locale => localeCode == null ? null : Locale(localeCode!);

  String formatTemp(double tempC, {bool includeUnit = true}) {
    final val = useFahrenheit ? (tempC * 9 / 5 + 32) : tempC;
    final unit = useFahrenheit ? '°F' : '°C';
    return includeUnit ? '${val.round()}$unit' : '${val.round()}°';
  }

  String formatSpeed(double kmh) =>
      useImperialDistance ? '${(kmh * 0.621371).round()} mph' : '${kmh.round()} km/h';

  String formatDistance(double meters) {
    if (useImperialDistance) {
      final feet = meters * 3.28084;
      if (feet >= 1320) {
        return '${(feet / 5280).toStringAsFixed(2)} mi';
      }
      return '${feet.round()} ft';
    }
    if (meters >= 1000) {
      return '${(meters / 1000).toStringAsFixed(2)} km';
    }
    return '${meters.round()} m';
  }

  UmbraSettings copyWith({
    String? localeCode,
    bool clearLocale = false,
    ThemeMode? themeMode,
    bool? useFahrenheit,
    bool? useImperialDistance,
    ActivityMode? selectedMode,
    double? lastLat,
    double? lastLon,
    String? lastCityName,
  }) {
    return UmbraSettings(
      localeCode: clearLocale ? null : (localeCode ?? this.localeCode),
      themeMode: themeMode ?? this.themeMode,
      useFahrenheit: useFahrenheit ?? this.useFahrenheit,
      useImperialDistance: useImperialDistance ?? this.useImperialDistance,
      selectedMode: selectedMode ?? this.selectedMode,
      lastLat: lastLat ?? this.lastLat,
      lastLon: lastLon ?? this.lastLon,
      lastCityName: lastCityName ?? this.lastCityName,
    );
  }
}
