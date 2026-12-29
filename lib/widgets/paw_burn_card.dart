import 'package:material_ui/material_ui.dart';

import '../core/comfort_engine.dart';
import '../core/l10n_helpers.dart';
import '../l10n/app_localizations.dart';
import '../models/environment_models.dart';
import '../theme/app_theme.dart';

class PawBurnCard extends StatelessWidget {
  const PawBurnCard({
    super.key,
    required this.asphaltTempC,
    required this.shadedTempC,
    required this.risk,
    required this.settings,
  });

  final double asphaltTempC;
  final double shadedTempC;
  final PawBurnRisk risk;
  final UmbraSettings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final riskColor = UmbraColors.pawColor(context, risk);
    final teal = UmbraColors.tealOf(context);
    final muted = UmbraColors.mutedOf(context);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: riskColor.withValues(alpha: 0.45), width: 1.2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.pets_rounded, color: riskColor, size: 19),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.asphaltTitle,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: riskColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    settings.formatTemp(asphaltTempC),
                    style: AppTheme.metricStyle(context, fontSize: 12, color: riskColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: _TempCompareTile(
                    label: l10n.asphaltSunlit,
                    value: settings.formatTemp(asphaltTempC),
                    color: riskColor,
                    icon: Icons.wb_sunny_rounded,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _TempCompareTile(
                    label: l10n.asphaltShaded,
                    value: settings.formatTemp(shadedTempC),
                    color: teal,
                    icon: Icons.park_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              l10n.pawRiskLabel(risk),
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: riskColor),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.pawRuleHint,
              style: TextStyle(fontSize: 11.5, color: muted, height: 1.3),
            ),
          ],
        ),
      ),
    );
  }
}

class _TempCompareTile extends StatelessWidget {
  const _TempCompareTile({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: color),
                ),
                Text(value, style: AppTheme.metricStyle(context, fontSize: 19, color: color)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
