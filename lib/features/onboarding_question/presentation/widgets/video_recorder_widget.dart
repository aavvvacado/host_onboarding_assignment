import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/onboarding_question_bloc.dart';
import '../bloc/onboarding_question_event.dart';
import '../bloc/onboarding_question_state.dart';

class VideoRecorderWidget extends StatefulWidget {
  const VideoRecorderWidget({super.key});

  @override
  State<VideoRecorderWidget> createState() => _VideoRecorderWidgetState();
}

class _VideoRecorderWidgetState extends State<VideoRecorderWidget> {
  VideoPlayerController? _videoPlayerController;
  String? _videoPath;
  bool _isPlaying = false;
  Duration _currentPosition = Duration.zero;

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  void _initializeVideoPlayer(String path) async {
    if (_videoPlayerController != null) {
      await _videoPlayerController!.dispose();
    }
    _videoPlayerController = VideoPlayerController.file(File(path));
    await _videoPlayerController!.initialize();

    // Add listener to update UI when video position changes
    _videoPlayerController!.addListener(_videoListener);

    if (mounted) {
      setState(() {});
    }
  }

  void _videoListener() {
    if (!mounted || _videoPlayerController == null) return;

    final isPlaying = _videoPlayerController!.value.isPlaying;
    final position = _videoPlayerController!.value.position;

    setState(() {
      _isPlaying = isPlaying;
      _currentPosition = position;
    });
  }

  void _togglePlayPause() {
    if (_videoPlayerController == null) return;

    if (_videoPlayerController!.value.isPlaying) {
      _videoPlayerController!.pause();
    } else {
      _videoPlayerController!.play();
    }
  }

  Future<void> _deleteVideo() async {
    if (!mounted) return;
    final currentState =
        context.read<OnboardingQuestionBloc>().state
            as OnboardingQuestionInitial;
    if (currentState.videoPath != null) {
      _videoPlayerController?.pause();
      _videoPlayerController?.dispose();
      _videoPlayerController = null;
      setState(() {
        _videoPath = null;
        _isPlaying = false;
      });
      context.read<OnboardingQuestionBloc>().add(const DeleteVideo());
    }
  }

  @override
  void dispose() {
    _videoPlayerController?.removeListener(_videoListener);
    _videoPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingQuestionBloc, OnboardingQuestionState>(
      builder: (context, state) {
        final currentState = state as OnboardingQuestionInitial;

        // If video is recorded, show player and delete
        final videoPath = currentState.videoPath ?? _videoPath;
        if (videoPath != null && !currentState.isRecordingVideo) {
          // Initialize video player if not already initialized or path changed
          final currentDataSource = _videoPlayerController?.dataSource ?? '';
          if (_videoPlayerController == null ||
              (!currentDataSource.contains(videoPath))) {
            _initializeVideoPlayer(videoPath);
            return const Center(child: CircularProgressIndicator());
          }

          // Get video duration - show current position if playing, otherwise total duration
          final videoDuration = _videoPlayerController!.value.duration;
          final displayDuration = _videoPlayerController!.value.isPlaying
              ? _currentPosition
              : (videoDuration.inMilliseconds > 0
                    ? videoDuration
                    : currentState.recordingDuration);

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
                  // Left: Video thumbnail with play button
                  GestureDetector(
                    onTap: _togglePlayPause,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: 60,
                            height: 60,
                            child: _videoPlayerController!.value.isInitialized
                                ? VideoPlayer(_videoPlayerController!)
                                : const SizedBox(),
                          ),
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
                            _videoPlayerController!.value.isPlaying
                                ? Icons.pause
                                : Icons.play_arrow,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12), // gap: 12px
                  // Middle/Right: "Video Recorded" • duration ... delete
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          'Video Recorded',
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
                          _formatDuration(displayDuration),
                          style: AppTextStyles.body2Regular.copyWith(
                            color: AppColors.text3,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: _deleteVideo,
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

        // Recording happens in full-screen page, so we don't show recording UI here
        // Show nothing - video recording is handled by full-screen page
        return const SizedBox.shrink();
      },
    );
  }
}
