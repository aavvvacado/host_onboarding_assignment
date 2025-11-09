import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Wavy progress indicator matching Figma design
class WavyProgressIndicator extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final Color? progressColor;
  final double height;
  final double lineThickness;

  const WavyProgressIndicator({
    super.key,
    required this.progress,
    this.progressColor,
    this.height = 4.0,
    this.lineThickness = 2.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, height),
      painter: _WavyProgressPainter(
        progress: progress,
        progressColor: progressColor ?? AppColors.primaryAccent,
        backgroundColor: AppColors.surfaceWhite1,
        height: height,
        lineThickness: lineThickness, // NEW
      ),
    );
  }
}

class _WavyProgressPainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;
  final double height;
  final double lineThickness;

  _WavyProgressPainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
    required this.height,
    required this.lineThickness,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final progressWidth = size.width * progress;
    final waveAmplitude = height * 0.8;
    final waveFrequency = 0.04; // Controls wave density

    // Draw full wavy line as background
    final fullPath = _createWavyPath(
      size.width,
      waveAmplitude,
      waveFrequency,
      size.height / 2,
    );
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = height
      ..strokeWidth = lineThickness
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(fullPath, backgroundPaint);

    // Draw progress (filled portion) on top of background
    if (progress > 0) {
      final progressPath = _createWavyPath(
        progressWidth,
        waveAmplitude,
        waveFrequency,
        size.height / 2,
      );
      final progressPaint = Paint()
        ..color = progressColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = height
        ..strokeWidth = lineThickness
        ..strokeCap = StrokeCap.round;

      canvas.drawPath(progressPath, progressPaint);
    }
  }

  Path _createWavyPath(
    double width,
    double amplitude,
    double frequency,
    double centerY,
  ) {
    final path = Path();
    path.moveTo(0, centerY);

    for (double x = 0; x <= width; x += 1) {
      final y = centerY + amplitude * math.sin(x * frequency * 2 * math.pi);
      path.lineTo(x, y);
    }

    return path;
  }

  @override
  bool shouldRepaint(_WavyProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor;
  }
}
