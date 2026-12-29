import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../models/geo_models.dart';
import '../state/umbra_controller.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final UmbraController controller;

  static const List<(String?, String)> _languages = <(String?, String)>[
    (null, 'System'),
    ('en', 'English'),
    ('es', 'Español'),
    ('fr', 'Français'),
    ('de', 'Deutsch'),
    ('it', 'Italiano'),
    ('pt', 'Português'),
    ('zh', '中文'),
    ('hi', 'हिन्दी'),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final muted = UmbraColors.mutedOf(context);
    final teal = UmbraColors.tealOf(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final s = controller.settings;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.settingsTitle)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 36),
            children: <Widget>[
              Card(
                color: teal.withValues(alpha: 0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(color: teal.withValues(alpha: 0.3)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Icon(Icons.public_rounded, color: teal, size: 26),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              l10n.openDataTitle,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: teal),
                            ),
                            const SizedBox(height: 3),
                            Text(l10n.openDataBody, style: TextStyle(fontSize: 12, color: muted, height: 1.35)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              Text(
                l10n.languageLabel.toUpperCase(),
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0, color: muted),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _languages.map((item) {
                  final code = item.$1;
                  final label = code == null ? l10n.languageSystem : item.$2;
                  return ChoiceChip(
                    label: Text(label),
                    selected: s.localeCode == code,
                    onSelected: (_) => controller.updateSettings(
                      code == null ? s.copyWith(clearLocale: true) : s.copyWith(localeCode: code),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),

              Text(
                l10n.themeLabel.toUpperCase(),
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0, color: muted),
              ),
              const SizedBox(height: 8),
              SegmentedButton<ThemeMode>(
                segments: <ButtonSegment<ThemeMode>>[
                  ButtonSegment<ThemeMode>(value: ThemeMode.system, label: Text(l10n.themeSystem)),
                  ButtonSegment<ThemeMode>(value: ThemeMode.light, label: Text(l10n.themeLight)),
                  ButtonSegment<ThemeMode>(value: ThemeMode.dark, label: Text(l10n.themeDark)),
                ],
                selected: <ThemeMode>{s.themeMode},
                onSelectionChanged: (sel) => controller.updateSettings(s.copyWith(themeMode: sel.first)),
              ),
              const SizedBox(height: 18),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(l10n.tempUnitLabel, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      SegmentedButton<bool>(
                        segments: const <ButtonSegment<bool>>[
                          ButtonSegment<bool>(value: false, label: Text('°C')),
                          ButtonSegment<bool>(value: true, label: Text('°F')),
                        ],
                        selected: <bool>{s.useFahrenheit},
                        onSelectionChanged: (sel) => controller.updateSettings(s.copyWith(useFahrenheit: sel.first)),
                      ),
                      const SizedBox(height: 14),
                      Text(l10n.distUnitLabel, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      SegmentedButton<bool>(
                        segments: const <ButtonSegment<bool>>[
                          ButtonSegment<bool>(value: false, label: Text('m / km')),
                          ButtonSegment<bool>(value: true, label: Text('ft / mi')),
                        ],
                        selected: <bool>{s.useImperialDistance},
                        onSelectionChanged: (sel) => controller.updateSettings(
                          s.copyWith(useImperialDistance: sel.first),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              Text(
                l10n.chooseCity.toUpperCase(),
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0, color: muted),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: kCityPresets.map((city) {
                  return ChoiceChip(
                    label: Text(city.name),
                    selected: s.lastCityName == city.name,
                    onSelected: (_) => controller.selectCity(city),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
