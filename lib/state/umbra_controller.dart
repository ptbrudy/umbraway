import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../data/cache_repository.dart';
import '../data/offline_sample_data.dart';
import '../models/environment_models.dart';
import '../models/geo_models.dart';
import '../services/open_meteo_service.dart';
import '../services/overpass_service.dart';

class UmbraController extends ChangeNotifier {
  UmbraController({
    CacheRepository? cacheRepo,
    OpenMeteoService? meteoService,
    OverpassService? overpassService,
  })  : _cacheRepo = cacheRepo ?? CacheRepository(),
        _meteoService = meteoService ?? OpenMeteoService(),
        _overpassService = overpassService ?? OverpassService();

  final CacheRepository _cacheRepo;
  final OpenMeteoService _meteoService;
  final OverpassService _overpassService;

  UmbraSettings _settings = const UmbraSettings();
  EnvironmentSnapshot _environment = OfflineSampleData.sampleEnvironment();
  List<BuildingFootprint> _buildings = OfflineSampleData.sampleBuildings();
  List<CoolSpot> _coolSpots = OfflineSampleData.sampleCoolSpots();
  bool _loading = false;
  int _selectedMinutes = _clampPreviewMinutes(DateTime.now().hour * 60 + DateTime.now().minute);
  CoolSpotType? _spotFilter;
  int _activeTab = 0;

  UmbraSettings get settings => _settings;
  EnvironmentSnapshot get environment => _environment;
  List<BuildingFootprint> get buildings => List<BuildingFootprint>.unmodifiable(_buildings);
  List<CoolSpot> get coolSpots => List<CoolSpot>.unmodifiable(_coolSpots);
  bool get isLoading => _loading;
  int get selectedMinutes => _selectedMinutes;
  CoolSpotType? get spotFilter => _spotFilter;
  int get activeTab => _activeTab;
  GeoPoint get center => GeoPoint(_settings.lastLat, _settings.lastLon);

  DateTime get selectedDateTime {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, _selectedMinutes ~/ 60, _selectedMinutes % 60);
  }

  List<CoolSpot> get filteredSpots {
    if (_spotFilter == null) return _coolSpots;
    return _coolSpots.where((s) => s.type == _spotFilter).toList();
  }

  Future<void> initialize() async {
    try {
      _settings = await _cacheRepo.loadSettings();
    } catch (_) {}
    try {
      final cachedEnv = await _cacheRepo.loadCachedEnvironment();
      if (cachedEnv != null) _environment = cachedEnv;
    } catch (_) {}
    try {
      final cachedMap = await _cacheRepo.loadCachedMapData();
      if (cachedMap != null && cachedMap.buildings.isNotEmpty) {
        _buildings = cachedMap.buildings;
        _coolSpots = cachedMap.spots;
      }
    } catch (_) {}
    notifyListeners();
  }

  void setTab(int index) {
    _activeTab = index;
    notifyListeners();
  }

  void setSelectedMinutes(int minutes) {
    _selectedMinutes = _clampPreviewMinutes(minutes);
    notifyListeners();
  }

  void resetToNow() {
    final now = DateTime.now();
    _selectedMinutes = _clampPreviewMinutes(now.hour * 60 + now.minute);
    notifyListeners();
  }

  void previewHourOnMap(int hour) {
    _selectedMinutes = _clampPreviewMinutes(hour * 60);
    _activeTab = 0;
    notifyListeners();
  }

  void setSpotFilter(CoolSpotType? filter) {
    _spotFilter = filter;
    notifyListeners();
  }

  Future<void> updateSettings(UmbraSettings updated) async {
    _settings = updated;
    notifyListeners();
    try {
      await _cacheRepo.saveSettings(updated);
    } catch (_) {}
  }

  Future<void> selectCity(CityPreset city) async {
    await updateSettings(
      _settings.copyWith(
        lastLat: city.lat,
        lastLon: city.lon,
        lastCityName: city.name,
      ),
    );
    await refreshCurrentLocation();
  }

  Future<bool> locateWithGps() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return false;
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        return false;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
      await updateSettings(
        _settings.copyWith(
          lastLat: pos.latitude,
          lastLon: pos.longitude,
          lastCityName: '${pos.latitude.toStringAsFixed(2)}, ${pos.longitude.toStringAsFixed(2)}',
        ),
      );
      await refreshCurrentLocation();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> refreshCurrentLocation() async {
    if (_loading) return;
    _loading = true;
    notifyListeners();

    final lat = _settings.lastLat;
    final lon = _settings.lastLon;
    final name = _settings.lastCityName;

    try {
      final env = await _meteoService.fetchEnvironment(
        latitude: lat,
        longitude: lon,
        locationName: name,
      );
      _environment = env;
      try {
        await _cacheRepo.saveCachedEnvironment(env);
      } catch (_) {}
    } catch (_) {
      // Keep cached/sample environment if offline.
    }

    try {
      final area = await _overpassService.fetchArea(latitude: lat, longitude: lon);
      if (area.buildings.isNotEmpty) {
        _buildings = area.buildings;
      }
      if (area.spots.isNotEmpty) {
        _coolSpots = area.spots;
      }
      try {
        await _cacheRepo.saveCachedMapData(_buildings, _coolSpots);
      } catch (_) {}
    } catch (_) {
      // Keep cached/sample buildings & spots if offline.
    }

    _loading = false;
    notifyListeners();
  }

  static int _clampPreviewMinutes(int minutes) => minutes.clamp(360, 1290); // 06:00 - 21:30
}
