// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'Mapa Sombra';

  @override
  String get tabComfort => 'Conforto';

  @override
  String get tabSettings => 'Definições';

  @override
  String get spotAll => 'Tudo';

  @override
  String get spotFountain => 'Fontes';

  @override
  String get spotPark => 'Parques';

  @override
  String get spotBench => 'Bancos';

  @override
  String get spotShelter => 'Abrigos';

  @override
  String get spotToilet => 'WC';

  @override
  String get spotUnnamed => 'Refúgio fresco';

  @override
  String get useGps => 'Usar GPS';

  @override
  String get refresh => 'Atualizar';

  @override
  String get nowButton => 'Agora';

  @override
  String get nightShadeAdvice => 'Após o pôr do sol — sombra total.';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return 'Prefira passeio $ew (ruas E–O) e $ns (ruas N–S) · ~$pct % sombra';
  }

  @override
  String get dirNorth => 'norte';

  @override
  String get dirSouth => 'sul';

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
    return '$min min a pé';
  }

  @override
  String get navigateExternal => 'Abrir no Mapas';

  @override
  String get offlineBadge => 'Dados exemplo / cache';

  @override
  String get liveBadge => 'Open-Meteo ao vivo';

  @override
  String get loadingData => 'A atualizar sombras e ar...';

  @override
  String get chooseCity => 'Escolher cidade';

  @override
  String get modeDogWalk => 'Passear cão';

  @override
  String get modeRun => 'Correr';

  @override
  String get modeStrollerSenior => 'Bebé e Sénior';

  @override
  String get verdictGood => 'Ótima hora para sair';

  @override
  String get verdictModerate => 'Saia com sombra e água';

  @override
  String get verdictAvoid => 'Evite o sol forte do meio-dia';

  @override
  String get bestWindowsTitle => 'Melhores horas hoje';

  @override
  String get previewShade => 'Ver sombra';

  @override
  String get asphaltTitle => 'Asfalto e patas';

  @override
  String get asphaltSunlit => 'Asfalto ao sol';

  @override
  String get asphaltShaded => 'Passeio à sombra';

  @override
  String get pawSafe => 'Seguro para patas';

  @override
  String get pawCaution => 'Atenção — teste com a mão';

  @override
  String get pawDanger => 'Queima! Vá pela sombra ou relva';

  @override
  String get pawRuleHint =>
      'Regra dos 5 segundos: se não aguenta a mão 5 s no chão, queima as patas.';

  @override
  String get metricTemp => 'Sensação';

  @override
  String get metricUv => 'Índice UV';

  @override
  String get metricAqi => 'Qualidade do ar';

  @override
  String get metricPollen => 'Pólen';

  @override
  String get uvLow => 'Baixo';

  @override
  String get uvModerate => 'Moderado';

  @override
  String get uvHigh => 'Alto';

  @override
  String get uvVeryHigh => 'Muito alto';

  @override
  String get aqiGood => 'Boa';

  @override
  String get aqiModerate => 'Razoável';

  @override
  String get aqiPoor => 'Má';

  @override
  String get pollenNa => 'N/D';

  @override
  String get pollenLow => 'Baixo';

  @override
  String get pollenModerate => 'Moderado';

  @override
  String get pollenHigh => 'Alto';

  @override
  String get timelineTitle => 'Conforto por hora (24 h)';

  @override
  String get timelineHint => 'Toque numa barra para ver a sombra a essa hora';

  @override
  String get nearestRefugesTitle => 'Refúgios frescos próximos';

  @override
  String get noSpotsMatch => 'Sem pontos próximos deste tipo.';

  @override
  String get settingsTitle => 'Definições';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Predefinição';

  @override
  String get themeLabel => 'Aspeto';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Calcário claro';

  @override
  String get themeDark => 'Crepúsculo escuro';

  @override
  String get unitsTitle => 'Unidades';

  @override
  String get tempUnitLabel => 'Temperatura';

  @override
  String get distUnitLabel => 'Distância';

  @override
  String get openDataTitle => '100 % Gratuito & Dados Abertos';

  @override
  String get openDataBody =>
      'As sombras são calculadas localmente com OpenStreetMap. Clima, UV, ar e pólen via Open-Meteo (sem chave, sem conta, sem anúncios nem rastreio).';

  @override
  String get gpsUnavailable =>
      'Localização indisponível — a usar cidade selecionada.';

  @override
  String get searchCityHint => 'Pesquisar qualquer cidade';

  @override
  String get searchNoResults => 'Nenhuma cidade encontrada';

  @override
  String get searchThisArea => 'Pesquisar nesta área';
}
