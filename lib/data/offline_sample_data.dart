import '../models/environment_models.dart';
import '../models/geo_models.dart';

class OfflineSampleData {
  static const GeoPoint defaultCenter = GeoPoint(40.4215, -3.6850);

  /// Built-in realistic city block footprints around Madrid (Retiro / Salamanca)
  /// so shadows and cool refuges render immediately on first boot & offline.
  static List<BuildingFootprint> sampleBuildings() {
    return <BuildingFootprint>[
      _rect('b1', 40.4226, -3.6872, 0.00055, 0.0011, 22),
      _rect('b2', 40.4226, -3.6855, 0.00055, 0.0011, 18),
      _rect('b3', 40.4226, -3.6838, 0.00055, 0.0010, 26),
      _rect('b4', 40.4215, -3.6874, 0.00060, 0.0010, 20),
      _rect('b5', 40.4215, -3.6857, 0.00055, 0.0011, 16),
      _rect('b6', 40.4215, -3.6839, 0.00058, 0.0009, 28),
      _rect('b7', 40.4204, -3.6872, 0.00055, 0.0012, 15),
      _rect('b8', 40.4204, -3.6854, 0.00050, 0.0010, 24),
      _rect('b9', 40.4203, -3.6837, 0.00052, 0.0011, 19),
      _rect('b10', 40.4235, -3.6865, 0.00048, 0.0012, 21),
      _rect('b11', 40.4235, -3.6845, 0.00052, 0.0010, 14),
      _rect('b12', 40.4193, -3.6864, 0.00052, 0.0011, 20),
      _rect('b13', 40.4193, -3.6845, 0.00048, 0.0011, 25),
      _rect('b14', 40.4220, -3.6884, 0.00065, 0.0007, 17),
      _rect('b15', 40.4210, -3.6826, 0.00065, 0.0007, 23),
      _rect('b16', 40.4222, -3.6825, 0.00045, 0.0008, 13),
    ];
  }

  static List<CoolSpot> sampleCoolSpots() {
    return const <CoolSpot>[
      CoolSpot(id: 'c1', name: 'Fuente Serrano', type: CoolSpotType.fountain, position: GeoPoint(40.4220, -3.6862)),
      CoolSpot(id: 'c2', name: 'Parque del Retiro — Puerta', type: CoolSpotType.park, position: GeoPoint(40.4200, -3.6846)),
      CoolSpot(id: 'c3', name: 'Banco sombreado Velázquez', type: CoolSpotType.bench, position: GeoPoint(40.4218, -3.6847)),
      CoolSpot(id: 'c4', name: 'Fuente Plaza Independencia', type: CoolSpotType.fountain, position: GeoPoint(40.4202, -3.6881)),
      CoolSpot(id: 'c5', name: 'Pérgola fresca Retiro', type: CoolSpotType.shelter, position: GeoPoint(40.4196, -3.6855)),
      CoolSpot(id: 'c6', name: 'Jardín de Alcalá', type: CoolSpotType.park, position: GeoPoint(40.4229, -3.6834)),
      CoolSpot(id: 'c7', name: 'Aseo público Retiro', type: CoolSpotType.toilet, position: GeoPoint(40.4195, -3.6836)),
      CoolSpot(id: 'c8', name: 'Banco calle Goya', type: CoolSpotType.bench, position: GeoPoint(40.4232, -3.6856)),
      CoolSpot(id: 'c9', name: 'Fuente Paseo del Prado', type: CoolSpotType.fountain, position: GeoPoint(40.4212, -3.6829)),
      CoolSpot(id: 'c10', name: 'Refugio sombreado Norte', type: CoolSpotType.shelter, position: GeoPoint(40.4230, -3.6869)),
    ];
  }

  static EnvironmentSnapshot sampleEnvironment({
    double latitude = 40.4215,
    double longitude = -3.6850,
    String locationName = 'Madrid',
    DateTime? localNow,
  }) {
    final now = localNow ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final hourly = List<HourlyEnvironment>.generate(24, (h) {
      // Realistic warm urban diurnal curve.
      final diurnal = _bellCurve(h, peakHour: 15, width: 5.5);
      final temp = 19.0 + (15.5 * diurnal);
      final apparent = temp + (2.0 * diurnal);
      final uv = (h >= 7 && h <= 20) ? (9.2 * _bellCurve(h, peakHour: 13.5, width: 3.0)) : 0.0;
      final radiation = (h >= 7 && h <= 20) ? (880.0 * _bellCurve(h, peakHour: 13.5, width: 3.2)) : 0.0;
      final eaqi = 24.0 + (26.0 * _bellCurve(h, peakHour: 16, width: 5.0));
      final pollen = 18.0 + (22.0 * diurnal);

      return HourlyEnvironment(
        time: today.add(Duration(hours: h)),
        tempC: temp,
        apparentTempC: apparent,
        uvIndex: uv,
        cloudCover: 12,
        shortwaveRadiationWm2: radiation,
        europeanAqi: eaqi,
        pm25: 7.0 + (6.0 * diurnal),
        ozone: 48.0 + (45.0 * diurnal),
        maxPollen: pollen,
      );
    });

    final current = hourly[now.hour.clamp(0, 23)];
    return EnvironmentSnapshot(
      fetchedAt: now,
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      currentTempC: current.tempC,
      currentApparentTempC: current.apparentTempC,
      currentHumidity: 36,
      currentWindKmh: 11,
      currentCloudCover: current.cloudCover,
      currentUvIndex: current.uvIndex,
      currentShortwaveRadiationWm2: current.shortwaveRadiationWm2,
      currentEaqi: current.europeanAqi,
      currentPm25: current.pm25,
      currentPm10: current.pm25 * 1.9,
      currentNo2: 19,
      currentOzone: current.ozone,
      currentMaxPollen: current.maxPollen,
      pollenAvailable: true,
      hourly: hourly,
      isOfflineFallback: true,
    );
  }

  static BuildingFootprint _rect(String id, double cLat, double cLon, double hLat, double hLon, double height) {
    return BuildingFootprint(
      id: id,
      heightMeters: height,
      vertices: <GeoPoint>[
        GeoPoint(cLat - hLat / 2, cLon - hLon / 2),
        GeoPoint(cLat - hLat / 2, cLon + hLon / 2),
        GeoPoint(cLat + hLat / 2, cLon + hLon / 2),
        GeoPoint(cLat + hLat / 2, cLon - hLon / 2),
      ],
    );
  }

  static double _bellCurve(int hour, {required double peakHour, required double width}) {
    final diff = (hour - peakHour) / width;
    final exp = -(diff * diff);
    return exp < -10 ? 0 : _fastExp(exp);
  }

  static double _fastExp(double x) {
    // Accurate polynomial/product approximation avoiding extra imports.
    var sum = 1.0;
    var term = 1.0;
    for (int i = 1; i <= 10; i++) {
      term *= x / i;
      sum += term;
    }
    return sum.clamp(0.0, 1.0);
  }
}
