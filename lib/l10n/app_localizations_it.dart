// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'Mappa Ombra';

  @override
  String get tabComfort => 'Comfort';

  @override
  String get tabSettings => 'Impostazioni';

  @override
  String get spotAll => 'Tutto';

  @override
  String get spotFountain => 'Fontane';

  @override
  String get spotPark => 'Parchi';

  @override
  String get spotBench => 'Panchine';

  @override
  String get spotShelter => 'Ripari';

  @override
  String get spotToilet => 'Bagni';

  @override
  String get spotUnnamed => 'Rifugio fresco';

  @override
  String get useGps => 'Usa GPS';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get nowButton => 'Adesso';

  @override
  String get nightShadeAdvice => 'Dopo il tramonto — ombra completa.';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return 'Marciapiede $ew (vie E–O) e $ns (vie N–S) · ~$pct % ombra';
  }

  @override
  String get dirNorth => 'nord';

  @override
  String get dirSouth => 'sud';

  @override
  String get dirEast => 'est';

  @override
  String get dirWest => 'ovest';

  @override
  String sunElevationLabel(int elev) {
    return 'Sole $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '$min min a piedi';
  }

  @override
  String get navigateExternal => 'Apri in Mappe';

  @override
  String get offlineBadge => 'Dati esempio / cache';

  @override
  String get liveBadge => 'Open-Meteo live';

  @override
  String get loadingData => 'Aggiornamento ombre e aria...';

  @override
  String get chooseCity => 'Scegli città';

  @override
  String get modeDogWalk => 'Passeggiata cane';

  @override
  String get modeRun => 'Corsa';

  @override
  String get modeStrollerSenior => 'Bimbi e anziani';

  @override
  String get verdictGood => 'Ottimo momento per uscire';

  @override
  String get verdictModerate => 'Esci cercando ombra e acqua';

  @override
  String get verdictAvoid => 'Evita sole e caldo centrale';

  @override
  String get bestWindowsTitle => 'Migliori fasce oggi';

  @override
  String get previewShade => 'Vedi ombra';

  @override
  String get asphaltTitle => 'Asfalto e zampe';

  @override
  String get asphaltSunlit => 'Asfalto al sole';

  @override
  String get asphaltShaded => 'Marciapiede in ombra';

  @override
  String get pawSafe => 'Sicuro per le zampe';

  @override
  String get pawCaution => 'Attenzione — prova con la mano';

  @override
  String get pawDanger => 'Scotta! Cammina su ombra o erba';

  @override
  String get pawRuleHint =>
      'Regola dei 5 secondi: se non reggi la mano sull\'asfalto per 5 s, scotta le zampe.';

  @override
  String get metricTemp => 'Percepita';

  @override
  String get metricUv => 'Indice UV';

  @override
  String get metricAqi => 'Qualità aria';

  @override
  String get metricPollen => 'Polline';

  @override
  String get uvLow => 'Basso';

  @override
  String get uvModerate => 'Moderato';

  @override
  String get uvHigh => 'Alto';

  @override
  String get uvVeryHigh => 'Molto alto';

  @override
  String get aqiGood => 'Buona';

  @override
  String get aqiModerate => 'Discreta';

  @override
  String get aqiPoor => 'Scarsa';

  @override
  String get pollenNa => 'N/D';

  @override
  String get pollenLow => 'Basso';

  @override
  String get pollenModerate => 'Moderato';

  @override
  String get pollenHigh => 'Alto';

  @override
  String get timelineTitle => 'Comfort orario (24 h)';

  @override
  String get timelineHint => 'Tocca una barra per vedere l\'ombra a quell\'ora';

  @override
  String get nearestRefugesTitle => 'Rifugi freschi vicini';

  @override
  String get noSpotsMatch => 'Nessun punto vicino di questo tipo.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get languageSystem => 'Di sistema';

  @override
  String get themeLabel => 'Aspetto';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Calcare chiaro';

  @override
  String get themeDark => 'Crepuscolo scuro';

  @override
  String get unitsTitle => 'Unità';

  @override
  String get tempUnitLabel => 'Temperatura';

  @override
  String get distUnitLabel => 'Distanza';

  @override
  String get openDataTitle => '100 % Gratuito & Open Data';

  @override
  String get openDataBody =>
      'Le ombre sono calcolate localmente da OpenStreetMap. Meteo, UV, aria e polline da Open-Meteo (nessuna chiave, account, pubblicità o tracciamento).';

  @override
  String get gpsUnavailable =>
      'Posizione non disponibile — uso città selezionata.';

  @override
  String get searchCityHint => 'Cerca qualsiasi città';

  @override
  String get searchNoResults => 'Nessuna città trovata';

  @override
  String get searchThisArea => 'Cerca in questa zona';
}
