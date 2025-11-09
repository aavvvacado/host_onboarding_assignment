import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/experience_entity.dart';
import '../../domain/repositories/experience_repository.dart';
import '../datasources/experience_remote_data_source.dart';
import '../models/experience_model.dart';

class ExperienceRepositoryImpl implements ExperienceRepository {
  final ExperienceRemoteDataSource remoteDataSource;

  ExperienceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ExperienceEntity>>> getExperiences({
    bool active = true,
  }) async {
    try {
      final experiences = await remoteDataSource.getExperiences(active: active);
      return Right(experiences.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
