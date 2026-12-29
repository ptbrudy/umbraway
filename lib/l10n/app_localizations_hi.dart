// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => 'छाया मानचित्र';

  @override
  String get tabComfort => 'आराम';

  @override
  String get tabSettings => 'सेटिंग्स';

  @override
  String get spotAll => 'सभी';

  @override
  String get spotFountain => 'पीने का पानी';

  @override
  String get spotPark => 'पार्क';

  @override
  String get spotBench => 'बेंच';

  @override
  String get spotShelter => 'छाया आश्रय';

  @override
  String get spotToilet => 'शौचालय';

  @override
  String get spotUnnamed => 'ठंडा स्थान';

  @override
  String get useGps => 'GPS उपयोग करें';

  @override
  String get refresh => 'रीफ़्रेश';

  @override
  String get nowButton => 'अभी';

  @override
  String get nightShadeAdvice => 'सूर्यास्त के बाद — पूरी सड़क पर छाया है।';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return '$ew फुटपाथ (पूर्व–पश्चिम सड़कें) और $ns फुटपाथ (उत्तर–दक्षिण सड़कें) चुनें · ~$pct% छाया';
  }

  @override
  String get dirNorth => 'उत्तर';

  @override
  String get dirSouth => 'दक्षिण';

  @override
  String get dirEast => 'पूर्व';

  @override
  String get dirWest => 'पश्चिम';

  @override
  String sunElevationLabel(int elev) {
    return 'सूर्य $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '$min मिनट पैदल';
  }

  @override
  String get navigateExternal => 'मैप्स में खोलें';

  @override
  String get offlineBadge => 'नमूना / कैश्ड डेटा';

  @override
  String get liveBadge => 'लाइव Open-Meteo';

  @override
  String get loadingData => 'छाया और वायु डेटा अपडेट हो रहा है...';

  @override
  String get chooseCity => 'शहर चुनें';

  @override
  String get modeDogWalk => 'डॉग वॉक';

  @override
  String get modeRun => 'दौड़';

  @override
  String get modeStrollerSenior => 'शिशु और बुजुर्ग';

  @override
  String get verdictGood => 'बाहर जाने का बढ़िया समय';

  @override
  String get verdictModerate => 'छाया और पानी के साथ निकलें';

  @override
  String get verdictAvoid => 'दोपहर की धूप और गर्मी से बचें';

  @override
  String get bestWindowsTitle => 'आज के सबसे अच्छे समय';

  @override
  String get previewShade => 'छाया देखें';

  @override
  String get asphaltTitle => 'सड़क की गर्मी और पंजों की सुरक्षा';

  @override
  String get asphaltSunlit => 'धूप में डामर';

  @override
  String get asphaltShaded => 'छाया वाला फुटपाथ';

  @override
  String get pawSafe => 'पंजों के लिए सुरक्षित';

  @override
  String get pawCaution => 'सावधानी — हाथ के पिछले हिस्से से जांचें';

  @override
  String get pawDanger => 'बहुत गर्म! केवल छाया या घास पर चलें';

  @override
  String get pawRuleHint =>
      '5-सेकंड नियम: यदि आप हथेली को 5 सेकंड तक सड़क पर नहीं रख सकते, तो यह पंजों को जला सकती है।';

  @override
  String get metricTemp => 'महसूस तापमान';

  @override
  String get metricUv => 'UV इंडेक्स';

  @override
  String get metricAqi => 'वायु गुणवत्ता';

  @override
  String get metricPollen => 'परागकण';

  @override
  String get uvLow => 'कम';

  @override
  String get uvModerate => 'मध्यम';

  @override
  String get uvHigh => 'उच्च';

  @override
  String get uvVeryHigh => 'अत्यधिक उच्च';

  @override
  String get aqiGood => 'अच्छी';

  @override
  String get aqiModerate => 'ठीक';

  @override
  String get aqiPoor => 'खराब';

  @override
  String get pollenNa => 'उपलब्ध नहीं';

  @override
  String get pollenLow => 'कम';

  @override
  String get pollenModerate => 'मध्यम';

  @override
  String get pollenHigh => 'उच्च';

  @override
  String get timelineTitle => '24 घंटे का आराम ग्राफ़';

  @override
  String get timelineHint =>
      'उस समय की छाया देखने के लिए किसी भी बार पर टैप करें';

  @override
  String get nearestRefugesTitle => 'नज़दीकी ठंडे स्थान';

  @override
  String get noSpotsMatch => 'आस-पास कोई मेल खाने वाला स्थान नहीं है।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get themeLabel => 'दिखावट';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट (चूना पत्थर)';

  @override
  String get themeDark => 'डार्क (गोधूलि)';

  @override
  String get unitsTitle => 'इकाइयाँ';

  @override
  String get tempUnitLabel => 'तापमान';

  @override
  String get distUnitLabel => 'दूरी';

  @override
  String get openDataTitle => '100% मुफ़्त और ओपन डेटा';

  @override
  String get openDataBody =>
      'छाया की गणना आपके फ़ोन पर OpenStreetMap इमारतों की ऊँचाई से होती है। मौसम, UV, वायु गुणवत्ता और पराग Open-Meteo से आते हैं (कोई API कुंजी, खाता, विज्ञापन या ट्रैकिंग नहीं)।';

  @override
  String get gpsUnavailable =>
      'लोकेशन उपलब्ध नहीं — चुने गए शहर का उपयोग किया जा रहा है।';

  @override
  String get searchCityHint => 'कोई भी शहर खोजें';

  @override
  String get searchNoResults => 'कोई शहर नहीं मिला';

  @override
  String get searchThisArea => 'इस इलाके में खोजें';
}
