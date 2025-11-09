import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';

class WaveformWidget extends StatefulWidget {
  final bool isRecording;
  final Duration duration;

  const WaveformWidget({
    super.key,
    required this.isRecording,
    required this.duration,
  });

  @override
  State<WaveformWidget> createState() => _WaveformWidgetState();
}

class _WaveformWidgetState extends State<WaveformWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late List<double> _barHeights;
  final math.Random _random = math.Random();
  double _time = 0.0;

  @override
  void initState() {
    super.initState();
    // Initialize bar heights with a smooth wave pattern
    _barHeights = List.generate(50, (index) => _calculateBarHeight(index, 0.0));
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    if (widget.isRecording) {
      _animationController.repeat();
    }
  }

  double _calculateBarHeight(int index, double time) {
    // Create a more realistic waveform using multiple sine waves
    // Base frequency with some variation
    final baseFreq = 0.1 + (index % 3) * 0.05;
    final phase = index * 0.2;
    
    // Combine multiple frequencies for more natural look
    final wave1 = math.sin(time * baseFreq + phase) * 0.5;
    final wave2 = math.sin(time * baseFreq * 2.3 + phase * 1.5) * 0.3;
    final wave3 = math.sin(time * baseFreq * 3.7 + phase * 2.1) * 0.2;
    
    // Add slight randomness for variation
    final noise = (_random.nextDouble() - 0.5) * 0.1;
    
    // Normalize to 0-1 range, then scale to 4-24px (more subtle range)
    final normalized = ((wave1 + wave2 + wave3 + noise + 1) / 2).clamp(0.0, 1.0);
    return 4.0 + (normalized * 20.0);
  }

  @override
  void didUpdateWidget(WaveformWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRecording && !_animationController.isAnimating) {
      _animationController.repeat();
    } else if (!widget.isRecording && _animationController.isAnimating) {
      _animationController.stop();
      // Keep static waveform when not recording
      _barHeights = List.generate(50, (index) => _calculateBarHeight(index, _time));
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        if (widget.isRecording) {
          // Update time for wave calculation
          _time += 0.1;
          // Update bar heights with smooth wave pattern
          _barHeights = List.generate(
            50,
            (index) => _calculateBarHeight(index, _time),
          );
        }
        // Show waveform - full width during recording, 60px when recorded (not playing)
        final barWidth = 2.0;
        final barMargin = 1.0;
        
        // During recording: use 50 bars for full width
        // When recorded (not playing): limit to 15 bars for 60px container
        final int maxBars = widget.isRecording ? 50 : 15;
        
        return Container(
          height: 40,
          width: widget.isRecording ? null : 60, // Full width during recording, fixed 60px when recorded
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: widget.isRecording ? MainAxisSize.max : MainAxisSize.min,
            children: List.generate(
              maxBars,
              (index) => Container(
                width: barWidth,
                margin: EdgeInsets.symmetric(horizontal: barMargin),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(1),
                ),
                height: _barHeights[index % _barHeights.length].clamp(4.0, 24.0),
              ),
            ),
          ),
        );
      },
    );
  }
}

