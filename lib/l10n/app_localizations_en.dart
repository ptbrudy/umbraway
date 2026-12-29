// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'Shade Map';

  @override
  String get tabComfort => 'Comfort';

  @override
  String get tabSettings => 'Settings';

  @override
  String get spotAll => 'All';

  @override
  String get spotFountain => 'Fountains';

  @override
  String get spotPark => 'Parks';

  @override
  String get spotBench => 'Benches';

  @override
  String get spotShelter => 'Shelters';

  @override
  String get spotToilet => 'Toilets';

  @override
  String get spotUnnamed => 'Cool refuge';

  @override
  String get useGps => 'Use GPS';

  @override
  String get refresh => 'Refresh';

  @override
  String get nowButton => 'Now';

  @override
  String get nightShadeAdvice => 'After sunset — full shade across streets.';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return 'Prefer $ew sidewalk (E–W streets) and $ns sidewalk (N–S streets) · ~$pct% shade';
  }

  @override
  String get dirNorth => 'north';

  @override
  String get dirSouth => 'south';

  @override
  String get dirEast => 'east';

  @override
  String get dirWest => 'west';

  @override
  String sunElevationLabel(int elev) {
    return 'Sun $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '$min min walk';
  }

  @override
  String get navigateExternal => 'Navigate in Maps';

  @override
  String get offlineBadge => 'Sample / cached data';

  @override
  String get liveBadge => 'Live Open-Meteo';

  @override
  String get loadingData => 'Updating shade & air data...';

  @override
  String get chooseCity => 'Choose city';

  @override
  String get modeDogWalk => 'Dog Walk';

  @override
  String get modeRun => 'Run';

  @override
  String get modeStrollerSenior => 'Baby & Senior';

  @override
  String get verdictGood => 'Great time to go out';

  @override
  String get verdictModerate => 'Go with shade & water';

  @override
  String get verdictAvoid => 'Avoid midday sun & heat';

  @override
  String get bestWindowsTitle => 'Best Windows Today';

  @override
  String get previewShade => 'Preview shade';

  @override
  String get asphaltTitle => 'Asphalt & Paw Safety';

  @override
  String get asphaltSunlit => 'Sunlit asphalt';

  @override
  String get asphaltShaded => 'Shaded sidewalk';

  @override
  String get pawSafe => 'Safe for paws';

  @override
  String get pawCaution => 'Caution — test with back of hand';

  @override
  String get pawDanger => 'Too hot — burns paws! Walk on shade/grass';

  @override
  String get pawRuleHint =>
      '5-second rule: if you can\'t hold your palm on the pavement for 5 s, it burns paws.';

  @override
  String get metricTemp => 'Feels Like';

  @override
  String get metricUv => 'UV Index';

  @override
  String get metricAqi => 'Air Quality';

  @override
  String get metricPollen => 'Pollen';

  @override
  String get uvLow => 'Low';

  @override
  String get uvModerate => 'Moderate';

  @override
  String get uvHigh => 'High';

  @override
  String get uvVeryHigh => 'Very high';

  @override
  String get aqiGood => 'Good';

  @override
  String get aqiModerate => 'Fair';

  @override
  String get aqiPoor => 'Poor';

  @override
  String get pollenNa => 'N/A';

  @override
  String get pollenLow => 'Low';

  @override
  String get pollenModerate => 'Moderate';

  @override
  String get pollenHigh => 'High';

  @override
  String get timelineTitle => '24-Hour Comfort Timeline';

  @override
  String get timelineHint => 'Tap any bar to preview shade at that hour';

  @override
  String get nearestRefugesTitle => 'Nearest Cool Refuges';

  @override
  String get noSpotsMatch => 'No matching spots nearby.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageSystem => 'System Default';

  @override
  String get themeLabel => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Limestone Light';

  @override
  String get themeDark => 'Dusk Dark';

  @override
  String get unitsTitle => 'Units';

  @override
  String get tempUnitLabel => 'Temperature';

  @override
  String get distUnitLabel => 'Distance';

  @override
  String get openDataTitle => '100% Free & Open Data';

  @override
  String get openDataBody =>
      'Shadows are computed locally from OpenStreetMap building heights. Weather, UV, air quality & pollen come from Open-Meteo (no API key, no account, no ads, zero tracking).';

  @override
  String get gpsUnavailable => 'Location unavailable — using selected city.';

  @override
  String get searchCityHint => 'Search any city';

  @override
  String get searchNoResults => 'No cities found';

  @override
  String get searchThisArea => 'Search this area';
}
