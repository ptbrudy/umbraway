import 'package:material_ui/material_ui.dart';

import '../core/comfort_engine.dart';
import '../theme/app_theme.dart';

class HourlyComfortChart extends StatelessWidget {
  const HourlyComfortChart({
    super.key,
    required this.scores,
    required this.selectedHour,
    required this.onHourTapped,
    this.height = 126,
  });

  final List<HourlyComfortScore> scores;
  final int selectedHour;
  final ValueChanged<HourlyComfortScore> onHourTapped;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (scores.isEmpty) return SizedBox(height: height);
    return LayoutBuilder(
      builder: (context, constraints) {
        final barSlot = constraints.maxWidth / scores.length;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) {
            final idx = (details.localPosition.dx / barSlot).floor().clamp(0, scores.length - 1);
            onHourTapped(scores[idx]);
          },
          child: SizedBox(
            height: height,
            width: constraints.maxWidth,
            child: CustomPaint(
              painter: _HourlyChartPainter(
                scores: scores,
                selectedHour: selectedHour,
                teal: UmbraColors.tealOf(context),
                amber: UmbraColors.amberOf(context),
                terra: UmbraColors.terraOf(context),
                muted: UmbraColors.mutedOf(context),
                ink: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HourlyChartPainter extends CustomPainter {
  _HourlyChartPainter({
    required this.scores,
    required this.selectedHour,
    required this.teal,
    required this.amber,
    required this.terra,
    required this.muted,
    required this.ink,
  });

  final List<HourlyComfortScore> scores;
  final int selectedHour;
  final Color teal;
  final Color amber;
  final Color terra;
  final Color muted;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final chartHeight = size.height - 22;
    final slotW = size.width / scores.length;
    final barW = (slotW * 0.66).clamp(3.0, 12.0);

    for (int i = 0; i < scores.length; i++) {
      final item = scores[i];
      final hNorm = (item.score / 100.0).clamp(0.08, 1.0);
      final barH = hNorm * (chartHeight - 8);
      final x = i * slotW + (slotW - barW) / 2;
      final y = chartHeight - barH;
      final isSelected = item.hour.time.hour == selectedHour;

      final color = switch (item.light) {
        TrafficLight.good => teal,
        TrafficLight.moderate => amber,
        TrafficLight.avoid => terra,
      };

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, barW, barH),
          const Radius.circular(4),
        ),
        Paint()..color = isSelected ? color : color.withValues(alpha: 0.55),
      );

      if (isSelected) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x - 1, y - 1, barW + 2, barH + 2),
            const Radius.circular(5),
          ),
          Paint()
            ..color = ink
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
      }

      if (item.hour.time.hour % 4 == 0) {
        final tp = TextPainter(
          text: TextSpan(
            text: item.hour.time.hour.toString().padLeft(2, '0'),
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
              color: isSelected ? ink : muted,
              fontFeatures: AppTheme.tabularFeatures,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(i * slotW + (slotW - tp.width) / 2, chartHeight + 5));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HourlyChartPainter oldDelegate) =>
      oldDelegate.selectedHour != selectedHour || oldDelegate.scores != scores;
}
