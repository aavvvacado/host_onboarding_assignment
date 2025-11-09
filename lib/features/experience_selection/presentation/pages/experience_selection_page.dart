import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/cross_hatch_background.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../bloc/experience_selection_bloc.dart';
import '../bloc/experience_selection_event.dart';
import '../bloc/experience_selection_state.dart';
import '../widgets/experience_card.dart';
import '../widgets/experience_text_field.dart';
import '../widgets/next_button.dart';

class ExperienceSelectionPage extends StatefulWidget {
  const ExperienceSelectionPage({super.key});

  @override
  State<ExperienceSelectionPage> createState() =>
      _ExperienceSelectionPageState();
}

class _ExperienceSelectionPageState extends State<ExperienceSelectionPage> {
  final ScrollController _scrollController = ScrollController();
  final ScrollController _listScrollController = ScrollController();
  List<int> _previousExperienceIds = [];

  @override
  void initState() {
    super.initState();
    context.read<ExperienceSelectionBloc>().add(const LoadExperiences());
  }
  
  @override
  void dispose() {
    _scrollController.dispose();
    _listScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true, // Handle keyboard visibility
      appBar: CustomAppBar(
        progress: 0.2, // Step 1 of 5 (approximately)
        progressColor: AppColors.primaryAccent,
        onBack: () => Navigator.of(context).pop(),
        onClose: () => Navigator.of(context).pop(),
      ),
      body: Stack(
        children: [
          // Wavy pattern background (upper 40%)
          CrossHatchBackground(
            child: Container(),
          ),
          // Gradient overlay to fade to black in lower 60%
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.35, 0.45, 1.0], // Sharp transition around 40%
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
          // Content
          GestureDetector(
            onTap: () {
              // Dismiss keyboard and unfocus text field when tapping outside
              FocusScope.of(context).unfocus();
            },
            child: BlocConsumer<ExperienceSelectionBloc, ExperienceSelectionState>(
            listener: (context, state) {
            if (state is ExperienceSelectionError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.negative,
                ),
              );
            }
            
            // Handle animation when card moves to first position
            if (state is ExperienceSelectionLoaded) {
              final currentIds = state.experiences.map((e) => e.id).toList();
              
              // Check if a card was moved to first position
              if (_previousExperienceIds.isNotEmpty &&
                  currentIds.isNotEmpty &&
                  currentIds[0] != _previousExperienceIds[0] &&
                  state.selectedExperienceIds.contains(currentIds[0])) {
                // Scroll to start to show the moved card
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (_listScrollController.hasClients) {
                    _listScrollController.animateTo(
                      0,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  }
                });
              }
              
              _previousExperienceIds = currentIds;
            }
          },
          builder: (context, state) {
            if (state is ExperienceSelectionLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryAccent,
                ),
              );
            }

            if (state is ExperienceSelectionLoaded) {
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Step number and question - left aligned
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: AppSpacing.md,
                                      bottom: AppSpacing.xs,
                                    ),
                                    child: Text(
                                      '01',
                                      style: AppTextStyles.subtext1Regular
                                          .copyWith(color: AppColors.text5),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: AppSpacing.lg,
                                    ),
                                    child: Text(
                                      'What kind of hotspots do you want to host?',
                                      style: AppTextStyles.heading2Bold,
                                    ),
                                  ),
                                  // Experience cards - horizontal scrollable with animation
                                  SizedBox(
                                    height: AppDimensions.cardHeight,
                                    child: AnimatedSwitcher(
                                      duration: const Duration(milliseconds: 400),
                                      transitionBuilder: (child, animation) {
                                        return SlideTransition(
                                          position: Tween<Offset>(
                                            begin: const Offset(0.3, 0.0),
                                            end: Offset.zero,
                                          ).animate(CurvedAnimation(
                                            parent: animation,
                                            curve: Curves.easeInOut,
                                          )),
                                          child: FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          ),
                                        );
                                      },
                                      child: ListView.builder(
                                        key: ValueKey(state.experiences.map((e) => e.id).join(',')),
                                        controller: _listScrollController,
                                        scrollDirection: Axis.horizontal,
                                        padding: EdgeInsets.zero,
                                        itemCount: state.experiences.length,
                                        itemBuilder: (context, index) {
                                          final experience =
                                              state.experiences[index];
                                          // Rotation pattern: +3, -3, 0, then repeat
                                          final rotationPattern = [
                                            3.0,
                                            -3.0,
                                            0.0,
                                          ];
                                          final rotation =
                                              rotationPattern[index % 3];
                                          
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              right: AppSpacing.cardSpacing +
                                                  5, // Add spacing between cards
                                            ),
                                            child: ExperienceCard(
                                              key: ValueKey(experience.id),
                                              experience: experience,
                                              isSelected: state
                                                  .selectedExperienceIds
                                                  .contains(experience.id),
                                              rotation: rotation,
                                              onTap: () {
                                                context
                                                    .read<
                                                      ExperienceSelectionBloc
                                                    >()
                                                    .add(
                                                      ToggleExperienceSelection(
                                                        experience,
                                                      ),
                                                    );
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),

                                  // Text field - full width
                                  ExperienceTextField(
                                    initialValue: state.text,
                                    onChanged: (text) {
                                      context
                                          .read<ExperienceSelectionBloc>()
                                          .add(UpdateText(text));
                                    },
                                    maxLength: 250,
                                  ),
                                  SizedBox(height: AppSpacing.buttonSpacing),
                                  // Next button - full width, centered
                                  NextButton(
                                    isEnabled:
                                        state.selectedExperienceIds.isNotEmpty,
                                    onPressed: () {
                                      // Log the state before navigation
                                      debugPrint(
                                        '=== Experience Selection State ===',
                                      );
                                      debugPrint(
                                        'Selected Experience IDs: ${state.selectedExperienceIds.toList()}',
                                      );
                                      debugPrint('Text: "${state.text}"');
                                      debugPrint(
                                        'Total Selected: ${state.selectedExperienceIds.length}',
                                      );
                                      debugPrint(
                                        '===================================',
                                      );

                                      // Dispatch event to BLoC (which also logs)
                                      context
                                          .read<ExperienceSelectionBloc>()
                                          .add(const NavigateToQuestion());

                                      // Navigate to onboarding question page
                                      context.push(
                                        '/onboarding',
                                        extra: {
                                          'selectedIds': state
                                              .selectedExperienceIds
                                              .toList(),
                                          'text': state.text,
                                        },
                                      );
                                    },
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
            }

            return const SizedBox.shrink();
          },
        ),
          ),
          ],
      ),
    );
  }
}
