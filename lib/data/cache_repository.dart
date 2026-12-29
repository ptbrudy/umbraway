import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/environment_models.dart';
import '../models/geo_models.dart';

class CacheRepository {
  static const String _keyLocale = 'locale_code';
  static const String _keyTheme = 'theme_mode';
  static const String _keyFahrenheit = 'use_fahrenheit';
  static const String _keyImperial = 'use_imperial';
  static const String _keyMode = 'activity_mode';
  static const String _keyLat = 'last_lat';
  static const String _keyLon = 'last_lon';
  static const String _keyCity = 'last_city';
  static const String _keyEnv = 'cached_environment_json';
  static const String _keyBuildings = 'cached_buildings_json';
  static const String _keySpots = 'cached_cool_spots_json';
  static const String _keyMapLat = 'cached_map_lat';
  static const String _keyMapLon = 'cached_map_lon';

  Future<UmbraSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final locale = prefs.getString(_keyLocale);
    final themeName = prefs.getString(_keyTheme);
    return UmbraSettings(
      localeCode: (locale == null || locale.isEmpty) ? null : locale,
      themeMode: ThemeMode.values.firstWhere(
        (m) => m.name == themeName,
        orElse: () => ThemeMode.system,
      ),
      useFahrenheit: prefs.getBool(_keyFahrenheit) ?? false,
      useImperialDistance: prefs.getBool(_keyImperial) ?? false,
      selectedMode: ActivityMode.fromName(prefs.getString(_keyMode)),
      lastLat: prefs.getDouble(_keyLat) ?? 40.4215,
      lastLon: prefs.getDouble(_keyLon) ?? -3.6850,
      lastCityName: prefs.getString(_keyCity) ?? 'Madrid',
    );
  }

  Future<void> saveSettings(UmbraSettings s) async {
    final prefs = await SharedPreferences.getInstance();
    if (s.localeCode == null) {
      await prefs.remove(_keyLocale);
    } else {
      await prefs.setString(_keyLocale, s.localeCode!);
    }
    await prefs.setString(_keyTheme, s.themeMode.name);
    await prefs.setBool(_keyFahrenheit, s.useFahrenheit);
    await prefs.setBool(_keyImperial, s.useImperialDistance);
    await prefs.setString(_keyMode, s.selectedMode.name);
    await prefs.setDouble(_keyLat, s.lastLat);
    await prefs.setDouble(_keyLon, s.lastLon);
    await prefs.setString(_keyCity, s.lastCityName);
  }

  Future<EnvironmentSnapshot?> loadCachedEnvironment() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyEnv);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return EnvironmentSnapshot.fromJson(decoded);
      }
    } catch (_) {}
    return null;
  }

  Future<void> saveCachedEnvironment(EnvironmentSnapshot snapshot) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEnv, jsonEncode(snapshot.toJson()));
  }

  Future<({List<BuildingFootprint> buildings, List<CoolSpot> spots})?> loadCachedMapData() async {
    final prefs = await SharedPreferences.getInstance();
    final rawB = prefs.getString(_keyBuildings);
    final rawS = prefs.getString(_keySpots);
    if (rawB == null || rawS == null) return null;
    try {
      final bList = (jsonDecode(rawB) as List<dynamic>)
          .whereType<Map<dynamic, dynamic>>()
          .map((m) => BuildingFootprint.fromJson(m.map((k, v) => MapEntry(k.toString(), v))))
          .toList();
      final sList = (jsonDecode(rawS) as List<dynamic>)
          .whereType<Map<dynamic, dynamic>>()
          .map((m) => CoolSpot.fromJson(m.map((k, v) => MapEntry(k.toString(), v))))
          .toList();
      return (buildings: bList, spots: sList);
    } catch (_) {
      return null;
    }
  }

  Future<GeoPoint?> loadCachedMapCenter() async {
    final prefs = await SharedPreferences.getInstance();
    final lat = prefs.getDouble(_keyMapLat);
    final lon = prefs.getDouble(_keyMapLon);
    return lat == null || lon == null ? null : GeoPoint(lat, lon);
  }

  Future<void> saveCachedMapData(
    List<BuildingFootprint> buildings,
    List<CoolSpot> spots,
    GeoPoint center,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_keyMapLat, center.lat);
    await prefs.setDouble(_keyMapLon, center.lon);
    await prefs.setString(_keyBuildings, jsonEncode(buildings.map((b) => b.toJson()).toList()));
    await prefs.setString(_keySpots, jsonEncode(spots.map((s) => s.toJson()).toList()));
  }
}
