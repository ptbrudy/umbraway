import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/comfort_engine.dart';
import '../theme/app_theme.dart';

class ComfortGauge extends StatelessWidget {
  const ComfortGauge({
    super.key,
    required this.score,
    required this.light,
    this.size = 86,
  });

  final int score;
  final TrafficLight light;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = UmbraColors.trafficColor(context, light);
    final track = UmbraColors.borderOf(context);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: score.clamp(0, 100).toDouble()),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _ComfortGaugePainter(
              progress: value / 100.0,
              activeColor: color,
              trackColor: track,
              strokeWidth: 7.0,
            ),
            child: Center(
              child: Text(
                value.round().toString(),
                style: AppTheme.metricStyle(
                  context,
                  fontSize: size * 0.34,
                  color: color,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ComfortGaugePainter extends CustomPainter {
  _ComfortGaugePainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.0, 1.0),
      false,
      Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(covariant _ComfortGaugePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.activeColor != activeColor;
}
