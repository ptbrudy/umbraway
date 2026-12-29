// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'Carte Ombre';

  @override
  String get tabComfort => 'Confort';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get spotAll => 'Tout';

  @override
  String get spotFountain => 'Fontaines';

  @override
  String get spotPark => 'Parcs';

  @override
  String get spotBench => 'Bancs';

  @override
  String get spotShelter => 'Abris';

  @override
  String get spotToilet => 'Toilettes';

  @override
  String get spotUnnamed => 'Refuge frais';

  @override
  String get useGps => 'Utiliser GPS';

  @override
  String get refresh => 'Actualiser';

  @override
  String get nowButton => 'Maintenant';

  @override
  String get nightShadeAdvice => 'Après le coucher du soleil — ombre totale.';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return 'Trottoir $ew (rues E–O) et trottoir $ns (rues N–S) · ~$pct % d\'ombre';
  }

  @override
  String get dirNorth => 'nord';

  @override
  String get dirSouth => 'sud';

  @override
  String get dirEast => 'est';

  @override
  String get dirWest => 'ouest';

  @override
  String sunElevationLabel(int elev) {
    return 'Soleil $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '$min min à pied';
  }

  @override
  String get navigateExternal => 'Ouvrir dans Cartes';

  @override
  String get offlineBadge => 'Données exemple / cache';

  @override
  String get liveBadge => 'Open-Meteo en direct';

  @override
  String get loadingData => 'Mise à jour ombres et air...';

  @override
  String get chooseCity => 'Choisir une ville';

  @override
  String get modeDogWalk => 'Promener chien';

  @override
  String get modeRun => 'Sortie course';

  @override
  String get modeStrollerSenior => 'Bébé & Senior';

  @override
  String get verdictGood => 'Bon moment pour sortir';

  @override
  String get verdictModerate => 'Sortez à l\'ombre avec de l\'eau';

  @override
  String get verdictAvoid => 'Évitez le soleil de midi';

  @override
  String get bestWindowsTitle => 'Meilleurs créneaux';

  @override
  String get previewShade => 'Voir l\'ombre';

  @override
  String get asphaltTitle => 'Asphalte et coussinets';

  @override
  String get asphaltSunlit => 'Asphalte au soleil';

  @override
  String get asphaltShaded => 'Trottoir à l\'ombre';

  @override
  String get pawSafe => 'Sûr pour les pattes';

  @override
  String get pawCaution => 'Prudence — testez avec la main';

  @override
  String get pawDanger => 'Brûlant ! Restez à l\'ombre ou sur l\'herbe';

  @override
  String get pawRuleHint =>
      'Règle des 5 secondes : si votre main ne tient pas 5 s au sol, ça brûle les coussinets.';

  @override
  String get metricTemp => 'Ressenti';

  @override
  String get metricUv => 'Indice UV';

  @override
  String get metricAqi => 'Qualité air';

  @override
  String get metricPollen => 'Pollen';

  @override
  String get uvLow => 'Faible';

  @override
  String get uvModerate => 'Modéré';

  @override
  String get uvHigh => 'Élevé';

  @override
  String get uvVeryHigh => 'Très élevé';

  @override
  String get aqiGood => 'Bonne';

  @override
  String get aqiModerate => 'Moyenne';

  @override
  String get aqiPoor => 'Mauvaise';

  @override
  String get pollenNa => 'N/D';

  @override
  String get pollenLow => 'Faible';

  @override
  String get pollenModerate => 'Modéré';

  @override
  String get pollenHigh => 'Élevé';

  @override
  String get timelineTitle => 'Confort sur 24 h';

  @override
  String get timelineHint => 'Touchez une barre pour prévisualiser l\'ombre';

  @override
  String get nearestRefugesTitle => 'Refuges frais proches';

  @override
  String get noSpotsMatch => 'Aucun point proche de ce type.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get languageLabel => 'Langue';

  @override
  String get languageSystem => 'Par défaut';

  @override
  String get themeLabel => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Calcaire clair';

  @override
  String get themeDark => 'Crépuscule sombre';

  @override
  String get unitsTitle => 'Unités';

  @override
  String get tempUnitLabel => 'Température';

  @override
  String get distUnitLabel => 'Distance';

  @override
  String get openDataTitle => '100 % Gratuit & Données Ouvertes';

  @override
  String get openDataBody =>
      'Les ombres sont calculées localement avec OpenStreetMap. Météo, UV, air et pollen via Open-Meteo (sans clé, sans compte, sans pub ni traceur).';

  @override
  String get gpsUnavailable =>
      'Position indisponible — ville sélectionnée utilisée.';

  @override
  String get searchCityHint => 'Rechercher une ville';

  @override
  String get searchNoResults => 'Aucune ville trouvée';

  @override
  String get searchThisArea => 'Rechercher dans cette zone';
}
