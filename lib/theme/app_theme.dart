import 'package:material_ui/material_ui.dart';

import '../core/comfort_engine.dart';
import '../models/geo_models.dart';

class UmbraColors {
  // Light: Sunlit Limestone
  static const Color lightBg = Color(0xFFF5F6F2);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E5DC);
  static const Color lightInk = Color(0xFF131A18);
  static const Color lightMuted = Color(0xFF606B68);
  static const Color lightIndigo = Color(0xFF2C497F);
  static const Color lightTeal = Color(0xFF1C7C6B);
  static const Color lightAmber = Color(0xFFD97D23);
  static const Color lightTerra = Color(0xFFC9432F);

  // Dark: Cool Dusk
  static const Color darkBg = Color(0xFF0F1418);
  static const Color darkCard = Color(0xFF182026);
  static const Color darkBorder = Color(0xFF27323B);
  static const Color darkInk = Color(0xFFEEF2F0);
  static const Color darkMuted = Color(0xFF96A4AA);
  static const Color darkIndigo = Color(0xFF6E94E6);
  static const Color darkTeal = Color(0xFF38B89F);
  static const Color darkAmber = Color(0xFFF2A54A);
  static const Color darkTerra = Color(0xFFE8604B);

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color indigoOf(BuildContext context) => isDark(context) ? darkIndigo : lightIndigo;
  static Color tealOf(BuildContext context) => isDark(context) ? darkTeal : lightTeal;
  static Color amberOf(BuildContext context) => isDark(context) ? darkAmber : lightAmber;
  static Color terraOf(BuildContext context) => isDark(context) ? darkTerra : lightTerra;
  static Color borderOf(BuildContext context) => isDark(context) ? darkBorder : lightBorder;
  static Color mutedOf(BuildContext context) => isDark(context) ? darkMuted : lightMuted;
  static Color cardOf(BuildContext context) => isDark(context) ? darkCard : lightCard;

  static Color trafficColor(BuildContext context, TrafficLight light) => switch (light) {
        TrafficLight.good => tealOf(context),
        TrafficLight.moderate => amberOf(context),
        TrafficLight.avoid => terraOf(context),
      };

  static Color pawColor(BuildContext context, PawBurnRisk risk) => switch (risk) {
        PawBurnRisk.safe => tealOf(context),
        PawBurnRisk.caution => amberOf(context),
        PawBurnRisk.danger => terraOf(context),
      };

  static Color spotColor(BuildContext context, CoolSpotType type) => switch (type) {
        CoolSpotType.fountain => indigoOf(context),
        CoolSpotType.park => tealOf(context),
        CoolSpotType.bench => amberOf(context),
        CoolSpotType.shelter => const Color(0xFF5D6A8A),
        CoolSpotType.toilet => const Color(0xFF6E5B7B),
      };
}

class AppTheme {
  static const List<FontFeature> tabularFeatures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  static TextStyle metricStyle(
    BuildContext context, {
    double fontSize = 22,
    FontWeight fontWeight = FontWeight.w800,
    Color? color,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: -0.4,
      color: color ?? Theme.of(context).colorScheme.onSurface,
      fontFeatures: tabularFeatures,
    );
  }

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: UmbraColors.lightIndigo,
      onPrimary: Colors.white,
      secondary: UmbraColors.lightTeal,
      onSecondary: Colors.white,
      error: UmbraColors.lightTerra,
      onError: Colors.white,
      surface: UmbraColors.lightCard,
      onSurface: UmbraColors.lightInk,
      outline: UmbraColors.lightBorder,
    );
    return _build(scheme, UmbraColors.lightBg, UmbraColors.lightBorder, UmbraColors.lightMuted);
  }

  static ThemeData dark() {
    const scheme = ColorScheme.dark(
      primary: UmbraColors.darkIndigo,
      onPrimary: Color(0xFF0A101B),
      secondary: UmbraColors.darkTeal,
      onSecondary: Color(0xFF081412),
      error: UmbraColors.darkTerra,
      onError: Colors.white,
      surface: UmbraColors.darkCard,
      onSurface: UmbraColors.darkInk,
      outline: UmbraColors.darkBorder,
    );
    return _build(scheme, UmbraColors.darkBg, UmbraColors.darkBorder, UmbraColors.darkMuted);
  }

  static ThemeData _build(ColorScheme scheme, Color bg, Color border, Color muted) {
    final isDark = scheme.brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      dividerColor: border,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        elevation: 0,
        indicatorColor: scheme.primary.withValues(alpha: isDark ? 0.24 : 0.14),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? scheme.primary : muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? scheme.primary : muted, size: 22);
        }),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        inactiveTrackColor: border,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withValues(alpha: 0.14),
      ),
    );
  }
}
