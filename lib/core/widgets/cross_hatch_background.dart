import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Wavy diagonal pattern background (Figma-like)
class CrossHatchBackground extends StatelessWidget {
  final Widget child;
  final double angleDeg; // rotation of the pattern
  final double spacing; // distance between stripes
  final double amplitude; // wave height
  final double period; // wave length
  final double strokeWidth;
  final double opacity;
  final Color color;

  const CrossHatchBackground({
    super.key,
    required this.child,
    this.angleDeg = -30, // gentle tilt
    this.spacing = 40, // wide spacing like the mock
    this.amplitude = 10, // subtle wave height
    this.period = 55, // longer wave = softer look
    this.strokeWidth = 2,
    this.opacity = 0.04, // faint!
    this.color = const Color(0x0DFFFFFF),

    // opacity controls visibility
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: AppColors.background),
        Positioned.fill(
          child: CustomPaint(
            painter: _StairWavePainter(
              angleRad: angleDeg * math.pi / 180,
              spacing: spacing,
              amplitude: amplitude,
              period: period,
              strokeWidth: strokeWidth,
              color: color.withValues(alpha: opacity),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _StairWavePainter extends CustomPainter {
  final double angleRad;
  final double spacing;
  final double amplitude;
  final double period;
  final double strokeWidth;
  final Color color;

  _StairWavePainter({
    required this.angleRad,
    required this.spacing,
    required this.amplitude,
    required this.period,
    required this.strokeWidth,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true
      ..strokeCap = StrokeCap.round;

    // Work in a rotated coordinate system so lines are perfectly parallel.
    canvas.save();
    // Center then rotate
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(angleRad);

    // Draw over a larger rect so corners are covered after rotation
    final drawW = size.width + size.height; // overscan
    final drawH = size.height + size.width;

    // We’ll draw horizontal base-lines in the rotated space.
    // All will sample the SAME wave function => same phase everywhere.
    // Start a bit above and below to cover overscan.
    final startY = -drawH / 2 - spacing;
    final endY = drawH / 2 + spacing;

    // Step across pixels; ~1.5 px per sample is plenty smooth
    final dx = 1.5;
    final twoPiOverPeriod = 2 * math.pi / period;

    for (double y = startY; y <= endY; y += spacing) {
      final path = Path();
      // Start at left overscan
      final startX = -drawW / 2 - 40;
      final endX = drawW / 2 + 40;

      // Use a sine with a gentle “flattening” to mimic the rounded-square look
      // sin(x) ^ 1.4 keeps peaks a touch flatter like the Figma asset.
      bool moved = false;
      for (double x = startX; x <= endX; x += dx) {
        final s = math.sin(x * twoPiOverPeriod);
        final shaped = math.pow(s.abs(), 1.4) * s.sign; // soft-rectified sine
        final yy = y + amplitude * shaped.toDouble();

        if (!moved) {
          path.moveTo(x, yy);
          moved = true;
        } else {
          path.lineTo(x, yy);
        }
      }

      canvas.drawPath(path, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _StairWavePainter old) =>
      old.angleRad != angleRad ||
      old.spacing != spacing ||
      old.amplitude != amplitude ||
      old.period != period ||
      old.strokeWidth != strokeWidth ||
      old.color != color;
}
