import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('pt'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'UmbraWay'**
  String get appTitle;

  /// No description provided for @tabMap.
  ///
  /// In en, this message translates to:
  /// **'Shade Map'**
  String get tabMap;

  /// No description provided for @tabComfort.
  ///
  /// In en, this message translates to:
  /// **'Comfort'**
  String get tabComfort;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @spotAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get spotAll;

  /// No description provided for @spotFountain.
  ///
  /// In en, this message translates to:
  /// **'Fountains'**
  String get spotFountain;

  /// No description provided for @spotPark.
  ///
  /// In en, this message translates to:
  /// **'Parks'**
  String get spotPark;

  /// No description provided for @spotBench.
  ///
  /// In en, this message translates to:
  /// **'Benches'**
  String get spotBench;

  /// No description provided for @spotShelter.
  ///
  /// In en, this message translates to:
  /// **'Shelters'**
  String get spotShelter;

  /// No description provided for @spotToilet.
  ///
  /// In en, this message translates to:
  /// **'Toilets'**
  String get spotToilet;

  /// No description provided for @spotUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Cool refuge'**
  String get spotUnnamed;

  /// No description provided for @useGps.
  ///
  /// In en, this message translates to:
  /// **'Use GPS'**
  String get useGps;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @nowButton.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nowButton;

  /// No description provided for @nightShadeAdvice.
  ///
  /// In en, this message translates to:
  /// **'After sunset — full shade across streets.'**
  String get nightShadeAdvice;

  /// No description provided for @sidewalkAdvice.
  ///
  /// In en, this message translates to:
  /// **'Prefer {ew} sidewalk (E–W streets) and {ns} sidewalk (N–S streets) · ~{pct}% shade'**
  String sidewalkAdvice(String ew, String ns, int pct);

  /// No description provided for @dirNorth.
  ///
  /// In en, this message translates to:
  /// **'north'**
  String get dirNorth;

  /// No description provided for @dirSouth.
  ///
  /// In en, this message translates to:
  /// **'south'**
  String get dirSouth;

  /// No description provided for @dirEast.
  ///
  /// In en, this message translates to:
  /// **'east'**
  String get dirEast;

  /// No description provided for @dirWest.
  ///
  /// In en, this message translates to:
  /// **'west'**
  String get dirWest;

  /// No description provided for @sunElevationLabel.
  ///
  /// In en, this message translates to:
  /// **'Sun {elev}°'**
  String sunElevationLabel(int elev);

  /// No description provided for @walkMinutes.
  ///
  /// In en, this message translates to:
  /// **'{min} min walk'**
  String walkMinutes(int min);

  /// No description provided for @navigateExternal.
  ///
  /// In en, this message translates to:
  /// **'Navigate in Maps'**
  String get navigateExternal;

  /// No description provided for @offlineBadge.
  ///
  /// In en, this message translates to:
  /// **'Sample / cached data'**
  String get offlineBadge;

  /// No description provided for @liveBadge.
  ///
  /// In en, this message translates to:
  /// **'Live Open-Meteo'**
  String get liveBadge;

  /// No description provided for @loadingData.
  ///
  /// In en, this message translates to:
  /// **'Updating shade & air data...'**
  String get loadingData;

  /// No description provided for @chooseCity.
  ///
  /// In en, this message translates to:
  /// **'Choose city'**
  String get chooseCity;

  /// No description provided for @modeDogWalk.
  ///
  /// In en, this message translates to:
  /// **'Dog Walk'**
  String get modeDogWalk;

  /// No description provided for @modeRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get modeRun;

  /// No description provided for @modeStrollerSenior.
  ///
  /// In en, this message translates to:
  /// **'Baby & Senior'**
  String get modeStrollerSenior;

  /// No description provided for @verdictGood.
  ///
  /// In en, this message translates to:
  /// **'Great time to go out'**
  String get verdictGood;

  /// No description provided for @verdictModerate.
  ///
  /// In en, this message translates to:
  /// **'Go with shade & water'**
  String get verdictModerate;

  /// No description provided for @verdictAvoid.
  ///
  /// In en, this message translates to:
  /// **'Avoid midday sun & heat'**
  String get verdictAvoid;

  /// No description provided for @bestWindowsTitle.
  ///
  /// In en, this message translates to:
  /// **'Best Windows Today'**
  String get bestWindowsTitle;

  /// No description provided for @previewShade.
  ///
  /// In en, this message translates to:
  /// **'Preview shade'**
  String get previewShade;

  /// No description provided for @asphaltTitle.
  ///
  /// In en, this message translates to:
  /// **'Asphalt & Paw Safety'**
  String get asphaltTitle;

  /// No description provided for @asphaltSunlit.
  ///
  /// In en, this message translates to:
  /// **'Sunlit asphalt'**
  String get asphaltSunlit;

  /// No description provided for @asphaltShaded.
  ///
  /// In en, this message translates to:
  /// **'Shaded sidewalk'**
  String get asphaltShaded;

  /// No description provided for @pawSafe.
  ///
  /// In en, this message translates to:
  /// **'Safe for paws'**
  String get pawSafe;

  /// No description provided for @pawCaution.
  ///
  /// In en, this message translates to:
  /// **'Caution — test with back of hand'**
  String get pawCaution;

  /// No description provided for @pawDanger.
  ///
  /// In en, this message translates to:
  /// **'Too hot — burns paws! Walk on shade/grass'**
  String get pawDanger;

  /// No description provided for @pawRuleHint.
  ///
  /// In en, this message translates to:
  /// **'5-second rule: if you can\'t hold your palm on the pavement for 5 s, it burns paws.'**
  String get pawRuleHint;

  /// No description provided for @metricTemp.
  ///
  /// In en, this message translates to:
  /// **'Feels Like'**
  String get metricTemp;

  /// No description provided for @metricUv.
  ///
  /// In en, this message translates to:
  /// **'UV Index'**
  String get metricUv;

  /// No description provided for @metricAqi.
  ///
  /// In en, this message translates to:
  /// **'Air Quality'**
  String get metricAqi;

  /// No description provided for @metricPollen.
  ///
  /// In en, this message translates to:
  /// **'Pollen'**
  String get metricPollen;

  /// No description provided for @uvLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get uvLow;

  /// No description provided for @uvModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get uvModerate;

  /// No description provided for @uvHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get uvHigh;

  /// No description provided for @uvVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get uvVeryHigh;

  /// No description provided for @aqiGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get aqiGood;

  /// No description provided for @aqiModerate.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get aqiModerate;

  /// No description provided for @aqiPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get aqiPoor;

  /// No description provided for @pollenNa.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get pollenNa;

  /// No description provided for @pollenLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get pollenLow;

  /// No description provided for @pollenModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get pollenModerate;

  /// No description provided for @pollenHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get pollenHigh;

  /// No description provided for @timelineTitle.
  ///
  /// In en, this message translates to:
  /// **'24-Hour Comfort Timeline'**
  String get timelineTitle;

  /// No description provided for @timelineHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any bar to preview shade at that hour'**
  String get timelineHint;

  /// No description provided for @nearestRefugesTitle.
  ///
  /// In en, this message translates to:
  /// **'Nearest Cool Refuges'**
  String get nearestRefugesTitle;

  /// No description provided for @noSpotsMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching spots nearby.'**
  String get noSpotsMatch;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get languageSystem;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeLabel;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Limestone Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dusk Dark'**
  String get themeDark;

  /// No description provided for @unitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get unitsTitle;

  /// No description provided for @tempUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get tempUnitLabel;

  /// No description provided for @distUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distUnitLabel;

  /// No description provided for @openDataTitle.
  ///
  /// In en, this message translates to:
  /// **'100% Free & Open Data'**
  String get openDataTitle;

  /// No description provided for @openDataBody.
  ///
  /// In en, this message translates to:
  /// **'Shadows are computed locally from OpenStreetMap building heights. Weather, UV, air quality & pollen come from Open-Meteo (no API key, no account, no ads, zero tracking).'**
  String get openDataBody;

  /// No description provided for @gpsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable — using selected city.'**
  String get gpsUnavailable;

  /// No description provided for @searchCityHint.
  ///
  /// In en, this message translates to:
  /// **'Search any city'**
  String get searchCityHint;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No cities found'**
  String get searchNoResults;

  /// No description provided for @searchThisArea.
  ///
  /// In en, this message translates to:
  /// **'Search this area'**
  String get searchThisArea;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
