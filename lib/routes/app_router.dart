import 'package:go_router/go_router.dart';
import '../features/experience_selection/presentation/pages/experience_selection_page.dart';
import '../features/onboarding_question/presentation/pages/onboarding_question_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'experience-selection',
      builder: (context, state) => const ExperienceSelectionPage(),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding-question',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return OnboardingQuestionPage(
          selectedIds: extra?['selectedIds'] as List<int>?,
          text: extra?['text'] as String?,
        );
      },
    ),
  ],
);

