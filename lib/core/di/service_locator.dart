import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../features/experience_selection/data/datasources/experience_remote_data_source.dart';
import '../../features/experience_selection/data/repositories/experience_repository_impl.dart';
import '../../features/experience_selection/domain/repositories/experience_repository.dart';
import '../../features/experience_selection/domain/usecases/get_experiences_usecase.dart';
import '../../features/experience_selection/presentation/bloc/experience_selection_bloc.dart';
import '../../features/onboarding_question/data/datasources/question_local_data_source.dart';
import '../../features/onboarding_question/data/repositories/question_repository_impl.dart';
import '../../features/onboarding_question/domain/repositories/question_repository.dart';
import '../../features/onboarding_question/domain/usecases/save_question_response_usecase.dart';
import '../../features/onboarding_question/domain/usecases/delete_media_usecase.dart';
import '../../features/onboarding_question/presentation/bloc/onboarding_question_bloc.dart';

final serviceLocator = GetIt.instance;

Future<void> init() async {
  // External
  serviceLocator.registerLazySingleton<Dio>(() => ApiClient.createDio());

  // Data sources
  serviceLocator.registerLazySingleton<ExperienceRemoteDataSource>(
    () => ExperienceRemoteDataSourceImpl(dio: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<QuestionLocalDataSource>(
    () => QuestionLocalDataSourceImpl(),
  );

  // Repositories
  serviceLocator.registerLazySingleton<ExperienceRepository>(
    () => ExperienceRepositoryImpl(
      remoteDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<QuestionRepository>(
    () => QuestionRepositoryImpl(
      localDataSource: serviceLocator(),
    ),
  );

  // Use cases
  serviceLocator.registerLazySingleton<GetExperiencesUseCase>(
    () => GetExperiencesUseCase(serviceLocator()),
  );
  serviceLocator.registerLazySingleton<SaveQuestionResponseUseCase>(
    () => SaveQuestionResponseUseCase(serviceLocator()),
  );
  serviceLocator.registerLazySingleton<DeleteMediaUseCase>(
    () => DeleteMediaUseCase(serviceLocator()),
  );

  // BLoCs
  serviceLocator.registerFactory<ExperienceSelectionBloc>(
    () => ExperienceSelectionBloc(
      getExperiences: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory<OnboardingQuestionBloc>(
    () => OnboardingQuestionBloc(
      saveResponse: serviceLocator(),
      deleteMedia: serviceLocator(),
      repository: serviceLocator(),
    ),
  );
}

