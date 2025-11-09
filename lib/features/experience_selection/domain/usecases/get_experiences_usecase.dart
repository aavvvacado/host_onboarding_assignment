import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/experience_entity.dart';
import '../repositories/experience_repository.dart';

class GetExperiencesUseCase {
  final ExperienceRepository repository;

  GetExperiencesUseCase(this.repository);

  Future<Either<Failure, List<ExperienceEntity>>> call({bool active = true}) async {
    return await repository.getExperiences(active: active);
  }
}

