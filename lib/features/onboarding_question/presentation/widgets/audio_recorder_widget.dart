import 'dart:ui';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/onboarding_question_bloc.dart';
import '../bloc/onboarding_question_event.dart';
import '../bloc/onboarding_question_state.dart';
import 'waveform_widget.dart';

/// One place to keep the shared dimensions so both states match pixel-perfect.
const _kCardRadius = 12.0;
const _kCardHeight = 132.0; // matches your screenshots
const _kSidePadding = 14.0;
const _kTopPadding = 10.0;
const _kBottomPadding = 12.0;
const _kCircleBtn = 40.0;
const _kGapSmall = 8.0;

class AudioRecorderWidget extends StatefulWidget {
  const AudioRecorderWidget({super.key});

  @override
  State<AudioRecorderWidget> createState() => _AudioRecorderWidgetState();
}

class _AudioRecorderWidgetState extends State<AudioRecorderWidget> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    // Ensure playback stops at end and doesn't loop
    _audioPlayer.setReleaseMode(ReleaseMode.stop);
    _audioPlayer.onPlayerStateChanged.listen((playerState) {
      if (playerState == PlayerState.completed) {
        if (mounted) setState(() => _isPlaying = false);
      } else if (playerState == PlayerState.playing) {
        if (mounted) setState(() => _isPlaying = true);
      } else if (playerState == PlayerState.paused) {
        if (mounted) setState(() => _isPlaying = false);
      }
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingQuestionBloc, OnboardingQuestionState>(
      builder: (context, state) {
        final s = state as OnboardingQuestionInitial;

        // ======== PLAYBACK CARD (Audio Recorded) ========
        if (s.audioPath != null && !s.isRecordingAudio) {
          return Container(
            width: double.infinity,
            height: 64,
            padding: const EdgeInsets.only(
              top: 8,
              right: 20,
              bottom: 8,
              left: 8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: const Color(0x0DFFFFFF), // #FFFFFF0D
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left: Play button (waveform only visible during playback)
                  GestureDetector(
                    onTap: () async {
                      if (_isPlaying) {
                        await _audioPlayer.pause();
                      } else {
                        await _audioPlayer.play(
                          DeviceFileSource(s.audioPath!),
                        );
                      }
                      if (mounted) setState(() => _isPlaying = !_isPlaying);
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.base2,
                          ),
                          child: _isPlaying
                              ? Center(
                                  child: WaveformWidget(
                                    isRecording: false, // Static waveform during playback (60px, 15 bars)
                                    duration: s.recordingDuration,
                                  ),
                                )
                              : const SizedBox(),
                        ),
                        // Play/Pause overlay button
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: AppColors.primaryAccent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isPlaying ? Icons.pause : Icons.play_arrow,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12), // gap: 12px
                  // Middle/Right: "Audio Recorded" • duration ... delete
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          'Audio Recorded',
                          style: AppTextStyles.body2Regular.copyWith(
                            color: AppColors.text1,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.text3,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatDuration(s.recordingDuration),
                          style: AppTextStyles.body2Regular.copyWith(
                            color: AppColors.text3,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () async {
                            if (_isPlaying) {
                              await _audioPlayer.stop();
                              if (mounted) setState(() => _isPlaying = false);
                            }
                            context.read<OnboardingQuestionBloc>().add(
                              const DeleteAudio(),
                            );
                          },
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          icon: Icon(
                            Icons.delete_outline,
                            color: AppColors.primaryAccent,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // ======== RECORDING CARD (Recording Audio...) ========
        if (s.isRecordingAudio) {
          return _GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top -> "Recording Audio..."
                Text(
                  'Recording Audio...',
                  style: AppTextStyles.body2Regular.copyWith(
                    color: AppColors.text1,
                  ),
                ),
                const Spacer(),
                // Bottom row -> Mic btn | waveform ... timer (right aligned)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _RoundAction(
                      icon: Icons.mic,
                      onTap: () {
                        context.read<OnboardingQuestionBloc>().add(
                          const StopAudioRecording(),
                        );
                      },
                    ),
                    const SizedBox(width: _kGapSmall),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: WaveformWidget(
                          isRecording: s.isRecordingAudio,
                          duration: s.recordingDuration,
                        ),
                      ),
                    ),
                    const SizedBox(width: _kGapSmall),
                    Text(
                      _formatDuration(s.recordingDuration),
                      style: AppTextStyles.body2Regular.copyWith(
                        color: AppColors.primaryAccent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        // ======== DEFAULT: Square mic button ========
        return SizedBox(
          width: 80,
          height: 80,
          child: ElevatedButton(
            onPressed: () {
              context.read<OnboardingQuestionBloc>().add(
                const StartAudioRecording(),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.base2,
              foregroundColor: AppColors.text3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  AppDimensions.buttonBorderRadius,
                ),
              ),
              padding: EdgeInsets.zero,
            ),
            child: const Icon(Icons.mic, size: 32),
          ),
        );
      },
    );
  }
}

/// Shared glass card used by both states so spacing/blur are identical.
class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: _kCardHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_kCardRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Container(
            padding: const EdgeInsets.only(
              left: _kSidePadding,
              right: _kSidePadding,
              top: _kTopPadding,
              bottom: _kBottomPadding,
            ),
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-1.0, -0.84),
                radius: 1.5,
                colors: [
                  const Color(0xFF222222).withValues(alpha: 0.2),
                  const Color(0xFF999999).withValues(alpha: 0.2),
                  const Color(0xFF222222).withValues(alpha: 0.2),
                ],
                stops: const [0.0, 0.4987, 1.0],
              ),
              borderRadius: BorderRadius.circular(_kCardRadius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Reusable circular action (play/pause/mic) matching size & alignment.
class _RoundAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _RoundAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _kCircleBtn,
      height: _kCircleBtn,
      child: Material(
        color: AppColors.primaryAccent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Center(child: Icon(icon, size: 20, color: Colors.white)),
        ),
      ),
    );
  }
}
