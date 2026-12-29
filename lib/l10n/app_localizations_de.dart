// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'Schattenkarte';

  @override
  String get tabComfort => 'Komfort';

  @override
  String get tabSettings => 'Einstellungen';

  @override
  String get spotAll => 'Alle';

  @override
  String get spotFountain => 'Brunnen';

  @override
  String get spotPark => 'Parks';

  @override
  String get spotBench => 'Bänke';

  @override
  String get spotShelter => 'Unterstände';

  @override
  String get spotToilet => 'WCs';

  @override
  String get spotUnnamed => 'Kühler Ort';

  @override
  String get useGps => 'GPS nutzen';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get nowButton => 'Jetzt';

  @override
  String get nightShadeAdvice => 'Nach Sonnenuntergang — kompletter Schatten.';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return 'Gehweg $ew (O–W-Straßen) und $ns (N–S-Straßen) · ~$pct % Schatten';
  }

  @override
  String get dirNorth => 'Norden';

  @override
  String get dirSouth => 'Süden';

  @override
  String get dirEast => 'Osten';

  @override
  String get dirWest => 'Westen';

  @override
  String sunElevationLabel(int elev) {
    return 'Sonne $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '$min Min. zu Fuß';
  }

  @override
  String get navigateExternal => 'In Karten öffnen';

  @override
  String get offlineBadge => 'Beispiel / Cache-Daten';

  @override
  String get liveBadge => 'Open-Meteo live';

  @override
  String get loadingData => 'Schatten & Luftdaten werden geladen...';

  @override
  String get chooseCity => 'Stadt wählen';

  @override
  String get modeDogWalk => 'Gassi gehen';

  @override
  String get modeRun => 'Laufen';

  @override
  String get modeStrollerSenior => 'Baby & Senior';

  @override
  String get verdictGood => 'Gute Zeit zum Rausgehen';

  @override
  String get verdictModerate => 'Mit Schatten & Wasser gehen';

  @override
  String get verdictAvoid => 'Mittagssonne & Hitze meiden';

  @override
  String get bestWindowsTitle => 'Beste Zeiten heute';

  @override
  String get previewShade => 'Schatten zeigen';

  @override
  String get asphaltTitle => 'Asphalt & Pfotenschutz';

  @override
  String get asphaltSunlit => 'Asphalt in der Sonne';

  @override
  String get asphaltShaded => 'Gehweg im Schatten';

  @override
  String get pawSafe => 'Sicher für Pfoten';

  @override
  String get pawCaution => 'Vorsicht — mit Hand testen';

  @override
  String get pawDanger => 'Zu heiß! Nur Schatten oder Rasen';

  @override
  String get pawRuleHint =>
      '5-Sekunden-Regel: Wenn der Handrücken nicht 5 s auf dem Asphalt bleibt, verbrennt er Pfoten.';

  @override
  String get metricTemp => 'Gefühlt';

  @override
  String get metricUv => 'UV-Index';

  @override
  String get metricAqi => 'Luftqualität';

  @override
  String get metricPollen => 'Pollen';

  @override
  String get uvLow => 'Niedrig';

  @override
  String get uvModerate => 'Mäßig';

  @override
  String get uvHigh => 'Hoch';

  @override
  String get uvVeryHigh => 'Sehr hoch';

  @override
  String get aqiGood => 'Gut';

  @override
  String get aqiModerate => 'Mäßig';

  @override
  String get aqiPoor => 'Schlecht';

  @override
  String get pollenNa => 'k. A.';

  @override
  String get pollenLow => 'Niedrig';

  @override
  String get pollenModerate => 'Mäßig';

  @override
  String get pollenHigh => 'Hoch';

  @override
  String get timelineTitle => '24-Stunden-Komfortverlauf';

  @override
  String get timelineHint => 'Tippe auf einen Balken für die Schatten-Vorschau';

  @override
  String get nearestRefugesTitle => 'Nächste kühle Orte';

  @override
  String get noSpotsMatch => 'Keine passenden Orte in der Nähe.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get themeLabel => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Kalkstein Hell';

  @override
  String get themeDark => 'Dämmerung Dunkel';

  @override
  String get unitsTitle => 'Einheiten';

  @override
  String get tempUnitLabel => 'Temperatur';

  @override
  String get distUnitLabel => 'Distanz';

  @override
  String get openDataTitle => '100 % Kostenlos & Open Data';

  @override
  String get openDataBody =>
      'Schatten werden lokal aus OpenStreetMap-Gebäudehöhen berechnet. Wetter, UV, Luft & Pollen via Open-Meteo (ohne API-Key, Konto, Werbung oder Tracking).';

  @override
  String get gpsUnavailable =>
      'Standort nicht verfügbar — gewählte Stadt aktiv.';

  @override
  String get searchCityHint => 'Beliebige Stadt suchen';

  @override
  String get searchNoResults => 'Keine Städte gefunden';

  @override
  String get searchThisArea => 'In diesem Gebiet suchen';
}
