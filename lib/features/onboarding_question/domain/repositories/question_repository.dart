import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/question_response_entity.dart';

abstract class QuestionRepository {
  Future<Either<Failure, String>> saveAudioFile(String filePath);
  Future<Either<Failure, String>> saveVideoFile(String filePath);
  Future<Either<Failure, void>> deleteAudioFile(String filePath);
  Future<Either<Failure, void>> deleteVideoFile(String filePath);
  Future<Either<Failure, void>> saveResponse(QuestionResponseEntity response);
}

