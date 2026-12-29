// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'Mapa Sombra';

  @override
  String get tabComfort => 'Confort';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get spotAll => 'Todo';

  @override
  String get spotFountain => 'Fuentes';

  @override
  String get spotPark => 'Parques';

  @override
  String get spotBench => 'Bancos';

  @override
  String get spotShelter => 'Refugios';

  @override
  String get spotToilet => 'Baños';

  @override
  String get spotUnnamed => 'Refugio fresco';

  @override
  String get useGps => 'Usar GPS';

  @override
  String get refresh => 'Actualizar';

  @override
  String get nowButton => 'Ahora';

  @override
  String get nightShadeAdvice =>
      'Tras la puesta de sol — sombra total en la calle.';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return 'Elige acera $ew (calles E–O) y acera $ns (calles N–S) · ~$pct % sombra';
  }

  @override
  String get dirNorth => 'norte';

  @override
  String get dirSouth => 'sur';

  @override
  String get dirEast => 'este';

  @override
  String get dirWest => 'oeste';

  @override
  String sunElevationLabel(int elev) {
    return 'Sol $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '$min min a pie';
  }

  @override
  String get navigateExternal => 'Abrir en Mapas';

  @override
  String get offlineBadge => 'Datos ejemplo / caché';

  @override
  String get liveBadge => 'Open-Meteo en vivo';

  @override
  String get loadingData => 'Actualizando sombras y aire...';

  @override
  String get chooseCity => 'Elegir ciudad';

  @override
  String get modeDogWalk => 'Pasear perro';

  @override
  String get modeRun => 'Salir a correr';

  @override
  String get modeStrollerSenior => 'Bebé y mayores';

  @override
  String get verdictGood => 'Buen momento para salir';

  @override
  String get verdictModerate => 'Sal buscando sombra y agua';

  @override
  String get verdictAvoid => 'Evita el sol y calor central';

  @override
  String get bestWindowsTitle => 'Mejores franjas hoy';

  @override
  String get previewShade => 'Ver sombra';

  @override
  String get asphaltTitle => 'Asfalto y almohadillas';

  @override
  String get asphaltSunlit => 'Asfalto al sol';

  @override
  String get asphaltShaded => 'Acera a la sombra';

  @override
  String get pawSafe => 'Seguro para sus patas';

  @override
  String get pawCaution => 'Precaución — prueba con la mano';

  @override
  String get pawDanger => '¡Quema! Ve solo por sombra o césped';

  @override
  String get pawRuleHint =>
      'Regla de los 5 segundos: si no aguantas el dorso de la mano 5 s en el suelo, quema sus patas.';

  @override
  String get metricTemp => 'Sensación';

  @override
  String get metricUv => 'Índice UV';

  @override
  String get metricAqi => 'Calidad aire';

  @override
  String get metricPollen => 'Polen';

  @override
  String get uvLow => 'Bajo';

  @override
  String get uvModerate => 'Moderado';

  @override
  String get uvHigh => 'Alto';

  @override
  String get uvVeryHigh => 'Muy alto';

  @override
  String get aqiGood => 'Buena';

  @override
  String get aqiModerate => 'Regular';

  @override
  String get aqiPoor => 'Mala';

  @override
  String get pollenNa => 'N/D';

  @override
  String get pollenLow => 'Bajo';

  @override
  String get pollenModerate => 'Moderado';

  @override
  String get pollenHigh => 'Alto';

  @override
  String get timelineTitle => 'Confort por horas (24 h)';

  @override
  String get timelineHint =>
      'Toca cualquier barra para ver la sombra a esa hora';

  @override
  String get nearestRefugesTitle => 'Refugios frescos cercanos';

  @override
  String get noSpotsMatch => 'No hay puntos cercanos de este tipo.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Del sistema';

  @override
  String get themeLabel => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Caliza claro';

  @override
  String get themeDark => 'Anochecer oscuro';

  @override
  String get unitsTitle => 'Unidades';

  @override
  String get tempUnitLabel => 'Temperatura';

  @override
  String get distUnitLabel => 'Distancia';

  @override
  String get openDataTitle => '100 % Gratis y Datos Abiertos';

  @override
  String get openDataBody =>
      'Las sombras se calculan en el móvil con alturas de edificios de OpenStreetMap. Clima, UV, calidad del aire y polen vienen de Open-Meteo (sin clave, sin cuenta, sin anuncios ni rastreo).';

  @override
  String get gpsUnavailable =>
      'Ubicación no disponible — usando la ciudad elegida.';

  @override
  String get searchCityHint => 'Buscar cualquier ciudad';

  @override
  String get searchNoResults => 'No se encontraron ciudades';

  @override
  String get searchThisArea => 'Buscar en esta zona';
}
