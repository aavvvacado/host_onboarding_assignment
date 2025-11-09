import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/question_response_entity.dart';
import '../../domain/repositories/question_repository.dart';
import '../datasources/question_local_data_source.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final QuestionLocalDataSource localDataSource;

  QuestionRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, String>> saveAudioFile(String filePath) async {
    try {
      final savedPath = await localDataSource.saveAudioFile(filePath);
      return Right(savedPath);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> saveVideoFile(String filePath) async {
    try {
      final savedPath = await localDataSource.saveVideoFile(filePath);
      return Right(savedPath);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAudioFile(String filePath) async {
    try {
      await localDataSource.deleteAudioFile(filePath);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteVideoFile(String filePath) async {
    try {
      await localDataSource.deleteVideoFile(filePath);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> saveResponse(QuestionResponseEntity response) async {
    // In a real app, this would save to a backend or local database
    // For now, we'll just return success
    return const Right(null);
  }
}

