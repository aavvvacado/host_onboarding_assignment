import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../bloc/onboarding_question_bloc.dart';
import '../bloc/onboarding_question_event.dart';
import '../bloc/onboarding_question_state.dart';
import '../pages/video_recording_page.dart';

class MediaRecorderButton extends StatelessWidget {
  const MediaRecorderButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingQuestionBloc, OnboardingQuestionState>(
      builder: (context, state) {
        final currentState = state as OnboardingQuestionInitial;
        final hasAudio = currentState.audioPath != null;
        final hasVideo = currentState.videoPath != null;
        final isAudioSelected = hasAudio || currentState.isRecordingAudio;
        final isVideoSelected = hasVideo || currentState.isRecordingVideo;

        // Either audio OR video - if one is recorded, hide the button completely
        if (hasAudio || hasVideo) {
          return const SizedBox.shrink();
        }

        return Container(
          height: AppDimensions.buttonHeight,
          decoration: BoxDecoration(
            color: AppColors.base2,
            borderRadius: BorderRadius.circular(
              AppDimensions.buttonBorderRadius,
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 20 / 255), // #FFFFFF14
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Microphone button (left half)
              Expanded(
                child: GestureDetector(
                  onTap: hasAudio
                      ? null
                      : () {
                          context.read<OnboardingQuestionBloc>().add(
                            const StartAudioRecording(),
                          );
                        },
                  child: Container(
                    decoration: isAudioSelected
                        ? BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment.center,
                              radius:
                                  0.8, // Covers full section including height
                              colors: [
                                const Color(
                                  0xFF999999,
                                ).withValues(alpha: 0.5), // Lighter center
                                const Color(
                                  0xFF555555,
                                ).withValues(alpha: 0.4), // Mid tone
                                const Color(
                                  0xFF222222,
                                ).withValues(alpha: 0.3), // Darker edges
                              ],
                              stops: const [0.0, 0.5, 1.0],
                            ),
                          )
                        : null,
                    child: Center(
                      child: Icon(
                        Icons.mic_outlined,
                        color: isAudioSelected
                            ? AppColors.text1
                            : AppColors.text3.withValues(alpha: 0.5),
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
              // Vertical divider
              Container(
                width: 1.5,
                height: 30,
                color: Colors.white.withValues(alpha: 0.1),
              ),
              // Video camera button (right half)
              Expanded(
                child: GestureDetector(
                  onTap: hasVideo
                      ? null
                      : () {
                          // Capture BLoC instance before navigation
                          final bloc = context.read<OnboardingQuestionBloc>();
                          // Navigate to full-screen video recording page
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (newContext) => BlocProvider.value(
                                value: bloc,
                                child: const VideoRecordingPage(),
                              ),
                            ),
                          );
                        },
                  child: Container(
                    decoration: isVideoSelected
                        ? BoxDecoration(
                            gradient: RadialGradient(
                              center: Alignment.center,
                              radius:
                                  0.8, // Covers full section including height
                              colors: [
                                const Color(
                                  0xFF999999,
                                ).withValues(alpha: 0.5), // Lighter center
                                const Color(
                                  0xFF555555,
                                ).withValues(alpha: 0.4), // Mid tone
                                const Color(
                                  0xFF222222,
                                ).withValues(alpha: 0.3), // Darker edges
                              ],
                              stops: const [0.0, 0.5, 1.0],
                            ),
                          )
                        : null,
                    child: Center(
                      child: Icon(
                        Icons.videocam_outlined,
                        color: isVideoSelected
                            ? AppColors.text1
                            : AppColors.text3.withValues(alpha: 0.5),
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
