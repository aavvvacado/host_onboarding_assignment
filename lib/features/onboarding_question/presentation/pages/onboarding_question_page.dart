import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/widgets/cross_hatch_background.dart';
import '../../../../core/widgets/onboarding_app_bar.dart';
import '../../../experience_selection/presentation/widgets/next_button.dart';
import '../bloc/onboarding_question_bloc.dart';
import '../bloc/onboarding_question_event.dart';
import '../bloc/onboarding_question_state.dart';
import '../widgets/audio_recorder_widget.dart';
import '../widgets/media_recorder_button.dart';
import '../widgets/question_text_field.dart';
import '../widgets/video_recorder_widget.dart';

class OnboardingQuestionPage extends StatefulWidget {
  final List<int>? selectedIds;
  final String? text;

  const OnboardingQuestionPage({super.key, this.selectedIds, this.text});

  @override
  State<OnboardingQuestionPage> createState() => _OnboardingQuestionPageState();
}

class _OnboardingQuestionPageState extends State<OnboardingQuestionPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true, // Handle keyboard visibility
      appBar: OnboardingAppBar(
        progress: 0.6, // Step 2 - more progress filled (60-70% as per design)
        progressColor: AppColors.primaryAccent,
        onBack: () => Navigator.of(context).pop(),
        onClose: () => Navigator.of(context).pop(),
      ),
      body: Stack(
        children: [
          // Wavy pattern background (upper 40%)
          CrossHatchBackground(child: Container()),
          // Blur effect beyond app bar - similar to app bar blur
          Positioned(
            top: -10,
            left: 20,
            right: 16,
            height: 50,
            child: ClipRect(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.08),
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),

          // Gradient overlay to fade to black in lower 60%
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [
                    0.0,
                    0.35,
                    0.45,
                    1.0,
                  ], // Sharp transition around 40%
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.background.withValues(alpha: 0.5), // Start fading
                    AppColors.background, // Solid black for lower 60%
                  ],
                ),
              ),
            ),
          ),
          // Content - must be on top of gradient
          BlocProvider(
            create: (context) => serviceLocator<OnboardingQuestionBloc>(),
            child: GestureDetector(
              onTap: () {
                // Dismiss keyboard and unfocus text field when tapping outside
                FocusScope.of(context).unfocus();
              },
              child: BlocBuilder<OnboardingQuestionBloc, OnboardingQuestionState>(
                builder: (context, state) {
                  final currentState = state as OnboardingQuestionInitial;

                  final hasAudio = currentState.audioPath != null;
                  final hasVideo = currentState.videoPath != null;
                  // Show media buttons only if neither audio nor video is recorded
                  // Hide when either audio OR video is recorded (either/or logic)
                  final showMediaButtons = !hasAudio && !hasVideo;

                  return SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          controller: _scrollController,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.screenPadding,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: IntrinsicHeight(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Spacer to push content to bottom
                                  const Spacer(),
                                  // Main content
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Step number and question - left aligned
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: AppSpacing.md,
                                          bottom: AppSpacing.xs,
                                        ),
                                        child: Text(
                                          '02',
                                          style: AppTextStyles.subtext1Regular
                                              .copyWith(color: AppColors.text5),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: AppSpacing.sm,
                                        ),
                                        child: Text(
                                          'Why do you want to host with us?',
                                          style: AppTextStyles.heading2Bold,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: AppSpacing.lg,
                                        ),
                                        child: Text(
                                          'Tell us about your intent and what motivates you to create experiences.',
                                          style: AppTextStyles.body2Regular,
                                        ),
                                      ),
                                      // Question text field
                                      QuestionTextField(
                                        initialValue: currentState.text,
                                        onChanged: (text) {
                                          context
                                              .read<OnboardingQuestionBloc>()
                                              .add(UpdateText(text));
                                        },
                                        maxLength: 600,
                                      ),
                                      SizedBox(
                                        height: AppSpacing.sectionSpacing,
                                      ),
                                      // Show recording UI when recording
                                      if (currentState.isRecordingAudio) ...[
                                        const AudioRecorderWidget(),
                                        SizedBox(height: AppSpacing.md),
                                      ],
                                      if (currentState.isRecordingVideo) ...[
                                        const VideoRecorderWidget(),
                                        SizedBox(height: AppSpacing.md),
                                      ],
                                      // Show recorded media
                                      if (hasAudio &&
                                          !currentState.isRecordingAudio) ...[
                                        const AudioRecorderWidget(),
                                        SizedBox(height: AppSpacing.md),
                                      ],
                                      if (hasVideo &&
                                          !currentState.isRecordingVideo) ...[
                                        const VideoRecorderWidget(),
                                        SizedBox(height: AppSpacing.md),
                                      ],
                                      // Media recorder button and Next button side by side
                                      SizedBox(
                                        height: AppSpacing.buttonSpacing,
                                      ),
                                      AnimatedSize(
                                        duration: const Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                        key: ValueKey(showMediaButtons), // Force rebuild when showMediaButtons changes
                                        child: Row(
                                          children: [
                                            // Combined mic/video button (only show if neither recorded)
                                            if (showMediaButtons) ...[
                                              Expanded(
                                                flex: 1,
                                                child: const MediaRecorderButton(),
                                              ),
                                              const SizedBox(
                                                width: AppSpacing.md,
                                              ),
                                            ],
                                            // Next button - animates width when media buttons disappear
                                            Expanded(
                                              flex: showMediaButtons ? 2 : 1,
                                              child: NextButton(
                                                isEnabled: currentState.text.isNotEmpty ||
                                                    hasAudio ||
                                                    hasVideo,
                                                onPressed: () {
                                                  context
                                                      .read<OnboardingQuestionBloc>()
                                                      .add(const SaveResponse());
                                                  // Navigate back or to next screen
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        'Response saved successfully',
                                                      ),
                                                      backgroundColor: AppColors.positive,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: AppSpacing.lg),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
