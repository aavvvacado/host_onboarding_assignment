import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/experience_entity.dart';

abstract class ExperienceRepository {
  Future<Either<Failure, List<ExperienceEntity>>> getExperiences({
    bool active = true,
  });
}
