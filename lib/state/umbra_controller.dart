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
    DateTime Function()? clock,
  })  : _clock = clock ?? DateTime.now,
        _cacheRepo = cacheRepo ?? CacheRepository(),
        _meteoService = meteoService ?? OpenMeteoService(),
        _overpassService = overpassService ?? OverpassService();

  /// Loaded data further than this from the selected point belongs elsewhere.
  static const double _sameAreaMeters = 400;
  static const double _sameWeatherMeters = 5000;
  static const Duration _liveFor = Duration(hours: 1);

  final DateTime Function() _clock;
  final CacheRepository _cacheRepo;
  final OpenMeteoService _meteoService;
  final OverpassService _overpassService;

  UmbraSettings _settings = const UmbraSettings();
  EnvironmentSnapshot _environment = OfflineSampleData.sampleEnvironment();
  List<BuildingFootprint> _buildings = OfflineSampleData.sampleBuildings();
  List<CoolSpot> _coolSpots = OfflineSampleData.sampleCoolSpots();
  GeoPoint _mapDataCenter = OfflineSampleData.defaultCenter;
  bool _loading = false;
  int _requestId = 0;
  /// Null while the slider follows the clock.
  int? _pickedMinutes;
  CoolSpot? _pendingFocus;
  CoolSpotType? _spotFilter;
  int _activeTab = 0;

  UmbraSettings get settings => _settings;
  EnvironmentSnapshot get environment => _environment;
  List<BuildingFootprint> get buildings => List<BuildingFootprint>.unmodifiable(_buildings);
  List<CoolSpot> get coolSpots => List<CoolSpot>.unmodifiable(_coolSpots);
  bool get isLoading => _loading;
  int get selectedMinutes {
    final now = localNow;
    return _pickedMinutes ?? _clampPreviewMinutes(now.hour * 60 + now.minute);
  }
  CoolSpotType? get spotFilter => _spotFilter;
  int get activeTab => _activeTab;
  GeoPoint get center => GeoPoint(_settings.lastLat, _settings.lastLon);

  /// UTC offset of the selected location. Falls back to the device offset when
  /// it is plausible for the longitude, else to the nautical time zone.
  Duration get utcOffset {
    final reported = _environment.utcOffsetSeconds;
    if (reported != null && _environmentIsHere) return Duration(seconds: reported);
    final solarHours = _settings.lastLon / 15.0;
    final device = _clock().timeZoneOffset;
    if ((device.inMinutes / 60.0 - solarHours).abs() <= 2.5) return device;
    return Duration(hours: solarHours.round());
  }

  /// Wall-clock time at the selected location (fields only, flagged as UTC).
  DateTime get localNow => _clock().toUtc().add(utcOffset);

  DateTime get selectedDateTime {
    final now = localNow;
    final minutes = selectedMinutes;
    return DateTime.utc(now.year, now.month, now.day, minutes ~/ 60, minutes % 60);
  }

  bool get _environmentIsHere =>
      GeoPoint(_environment.latitude, _environment.longitude).distanceMetersTo(center) <
      _sameWeatherMeters;

  /// True only for recently fetched data, so old cache is never shown as live.
  bool get isLiveData =>
      !_environment.isOfflineFallback && _clock().difference(_environment.fetchedAt) < _liveFor;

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
        _mapDataCenter = await _cacheRepo.loadCachedMapCenter() ?? center;
      }
    } catch (_) {}
    _dropForeignData();
    notifyListeners();
  }

  void setTab(int index) {
    _activeTab = index;
    notifyListeners();
  }

  void setSelectedMinutes(int minutes) {
    _pickedMinutes = _clampPreviewMinutes(minutes);
    notifyListeners();
  }

  void resetToNow() {
    _pickedMinutes = null;
    notifyListeners();
  }

  void previewHourOnMap(int hour) {
    _pickedMinutes = _clampPreviewMinutes(hour * 60);
    _activeTab = 0;
    notifyListeners();
  }

  /// Opens the map centred on [spot].
  void focusSpot(CoolSpot spot) {
    _spotFilter = spot.type;
    _pendingFocus = spot;
    _activeTab = 0;
    notifyListeners();
  }

  CoolSpot? takePendingFocus() {
    final spot = _pendingFocus;
    _pendingFocus = null;
    return spot;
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

  Future<List<CityPreset>> searchCities(String query) {
    return _meteoService.searchCities(query, language: _settings.localeCode ?? 'en');
  }

  Future<void> selectCity(CityPreset city) => selectLocation(city.center, city.name);

  Future<void> selectLocation(GeoPoint point, String name) async {
    final saved = updateSettings(
      _settings.copyWith(lastLat: point.lat, lastLon: point.lon, lastCityName: name),
    );
    _pickedMinutes = null;
    _dropForeignData();
    notifyListeners();
    await saved;
    await refreshCurrentLocation();
  }

  /// Never show another area's weather, buildings or refuges under this one.
  void _dropForeignData() {
    if (_mapDataCenter.distanceMetersTo(center) > _sameAreaMeters) {
      _buildings = <BuildingFootprint>[];
      _coolSpots = <CoolSpot>[];
      _mapDataCenter = center;
    }
    if (!_environmentIsHere) {
      _environment = OfflineSampleData.sampleEnvironment(
        latitude: _settings.lastLat,
        longitude: _settings.lastLon,
        locationName: _settings.lastCityName,
        localNow: localNow,
      );
    }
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
      await selectLocation(
        GeoPoint(pos.latitude, pos.longitude),
        coordinateName(pos.latitude, pos.longitude),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> refreshCurrentLocation() async {
    // A newer request supersedes the one in flight instead of being dropped.
    final request = ++_requestId;
    _loading = true;
    notifyListeners();

    final target = center;
    final name = _settings.lastCityName;

    try {
      final env = await _meteoService.fetchEnvironment(
        latitude: target.lat,
        longitude: target.lon,
        locationName: name,
      );
      if (request != _requestId) return;
      _environment = env;
      notifyListeners();
      try {
        await _cacheRepo.saveCachedEnvironment(env);
      } catch (_) {}
    } catch (_) {
      // Keep cached/sample environment if offline.
    }
    if (request != _requestId) return;

    try {
      final area = await _overpassService.fetchArea(latitude: target.lat, longitude: target.lon);
      if (request != _requestId) return;
      _buildings = area.buildings;
      _coolSpots = area.spots;
      _mapDataCenter = target;
      try {
        await _cacheRepo.saveCachedMapData(_buildings, _coolSpots, target);
      } catch (_) {}
    } catch (_) {
      // Keep cached/sample buildings & spots if offline.
    }
    if (request != _requestId) return;

    _loading = false;
    notifyListeners();
  }

  static String coordinateName(double lat, double lon) =>
      '${lat.toStringAsFixed(3)}, ${lon.toStringAsFixed(3)}';

  static int _clampPreviewMinutes(int minutes) => minutes.clamp(360, 1290); // 06:00 - 21:30
}
