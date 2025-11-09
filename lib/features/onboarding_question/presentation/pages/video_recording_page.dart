import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/onboarding_question_bloc.dart';
import '../bloc/onboarding_question_event.dart';
import '../bloc/onboarding_question_state.dart';

class VideoRecordingPage extends StatefulWidget {
  const VideoRecordingPage({super.key});

  @override
  State<VideoRecordingPage> createState() => _VideoRecordingPageState();
}

class _VideoRecordingPageState extends State<VideoRecordingPage> {
  final ImagePicker _picker = ImagePicker();
  bool _isRecording = false;

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  void initState() {
    super.initState();
    // Start recording immediately when page opens
    _startRecording();
  }

  Future<void> _startRecording() async {
    try {
      // Request camera permission first
      final cameraStatus = await Permission.camera.request();
      if (!cameraStatus.isGranted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Camera permission is required to record video'),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.of(context).pop();
        }
        return;
      }

      // Request microphone permission for video recording
      final micStatus = await Permission.microphone.request();
      if (!micStatus.isGranted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Microphone permission is required to record video'),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.of(context).pop();
        }
        return;
      }

      setState(() {
        _isRecording = true;
      });

      // Dispatch event to start timer
      if (mounted) {
        context.read<OnboardingQuestionBloc>().add(const StartVideoRecording());
      }

      // Open native camera app for video recording
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.camera,
        maxDuration: const Duration(minutes: 5),
        preferredCameraDevice: CameraDevice.front, // Always use front camera
      );

      if (video != null) {
        // Video recorded successfully
        debugPrint('Video recorded: ${video.path}');
        
        // Validate file exists
        final file = File(video.path);
        if (await file.exists()) {
          final fileSize = await file.length();
          debugPrint('Video file size: $fileSize bytes');
          
          if (fileSize > 0 && mounted) {
            // Save video through BLoC
            context.read<OnboardingQuestionBloc>().add(
              StopVideoRecording(videoPath: video.path),
            );
            
            // Wait a bit for save operation
            await Future.delayed(const Duration(milliseconds: 500));
            
            // Navigate back
            if (mounted) {
              Navigator.of(context).pop();
            }
            return;
          }
        }
      }

      // User cancelled or error occurred
      if (mounted) {
        setState(() {
          _isRecording = false;
        });
        context.read<OnboardingQuestionBloc>().add(const CancelVideoRecording());
        Navigator.of(context).pop();
      }
    } catch (e) {
      debugPrint('Error recording video: $e');
      if (mounted) {
        setState(() {
          _isRecording = false;
        });
        context.read<OnboardingQuestionBloc>().add(const CancelVideoRecording());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to record video: $e'),
            backgroundColor: Colors.red,
          ),
        );
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> _cancelRecording() async {
    if (mounted) {
      setState(() {
        _isRecording = false;
      });
      context.read<OnboardingQuestionBloc>().add(const CancelVideoRecording());
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          await _cancelRecording();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: [
              // Loading indicator while opening camera
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(
                      color: AppColors.primaryAccent,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Opening camera...',
                      style: AppTextStyles.body1Regular.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Recording will start automatically',
                      style: AppTextStyles.body2Regular.copyWith(
                        color: AppColors.text3,
                      ),
                    ),
                  ],
                ),
              ),

              // Top bar with close button
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: _cancelRecording,
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      // Timer (only show when recording)
                      if (_isRecording)
                        BlocBuilder<OnboardingQuestionBloc, OnboardingQuestionState>(
                          buildWhen: (previous, current) {
                            if (previous is OnboardingQuestionInitial &&
                                current is OnboardingQuestionInitial) {
                              return previous.recordingDuration !=
                                  current.recordingDuration;
                            }
                            return false;
                          },
                          builder: (context, state) {
                            if (state is OnboardingQuestionInitial) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      _formatDuration(state.recordingDuration),
                                      style: AppTextStyles.body1Bold.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),

              // Bottom info
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Recording in camera app...',
                        style: AppTextStyles.body2Regular.copyWith(
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tap the record button in the camera app to start',
                        style: AppTextStyles.body2Regular.copyWith(
                          color: AppColors.text3,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
