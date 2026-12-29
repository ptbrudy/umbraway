import 'package:material_ui/material_ui.dart';

import '../core/comfort_engine.dart';
import '../l10n/app_localizations.dart';
import '../models/environment_models.dart';
import '../models/geo_models.dart';

extension UmbraL10nHelpers on AppLocalizations {
  String spotTypeLabel(CoolSpotType type) => switch (type) {
        CoolSpotType.fountain => spotFountain,
        CoolSpotType.park => spotPark,
        CoolSpotType.bench => spotBench,
        CoolSpotType.shelter => spotShelter,
        CoolSpotType.toilet => spotToilet,
      };

  IconData spotIcon(CoolSpotType type) => switch (type) {
        CoolSpotType.fountain => Icons.water_drop_rounded,
        CoolSpotType.park => Icons.park_rounded,
        CoolSpotType.bench => Icons.chair_rounded,
        CoolSpotType.shelter => Icons.roofing_rounded,
        CoolSpotType.toilet => Icons.wc_rounded,
      };

  String modeLabel(ActivityMode mode) => switch (mode) {
        ActivityMode.dogWalk => modeDogWalk,
        ActivityMode.run => modeRun,
        ActivityMode.strollerSenior => modeStrollerSenior,
      };

  IconData modeIcon(ActivityMode mode) => switch (mode) {
        ActivityMode.dogWalk => Icons.pets_rounded,
        ActivityMode.run => Icons.directions_run_rounded,
        ActivityMode.strollerSenior => Icons.child_friendly_rounded,
      };

  String verdictLabel(TrafficLight light) => switch (light) {
        TrafficLight.good => verdictGood,
        TrafficLight.moderate => verdictModerate,
        TrafficLight.avoid => verdictAvoid,
      };

  String pawRiskLabel(PawBurnRisk risk) => switch (risk) {
        PawBurnRisk.safe => pawSafe,
        PawBurnRisk.caution => pawCaution,
        PawBurnRisk.danger => pawDanger,
      };

  String cardinalWord(String code) => switch (code) {
        'N' => dirNorth,
        'S' => dirSouth,
        'E' => dirEast,
        _ => dirWest,
      };

  String uvLevelLabel(double uv) {
    if (uv < 3) return uvLow;
    if (uv < 6) return uvModerate;
    if (uv < 8) return uvHigh;
    return uvVeryHigh;
  }

  String aqiLevelLabel(double eaqi) {
    if (eaqi < 40) return aqiGood;
    if (eaqi < 65) return aqiModerate;
    return aqiPoor;
  }

  String pollenLevelLabel(double? pollen, bool available) {
    if (!available || pollen == null) return pollenNa;
    if (pollen < 20) return pollenLow;
    if (pollen < 60) return pollenModerate;
    return pollenHigh;
  }
}
