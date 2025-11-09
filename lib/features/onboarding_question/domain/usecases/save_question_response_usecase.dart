import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/question_response_entity.dart';
import '../repositories/question_repository.dart';

class SaveQuestionResponseUseCase {
  final QuestionRepository repository;

  SaveQuestionResponseUseCase(this.repository);

  Future<Either<Failure, void>> call(QuestionResponseEntity response) async {
    return await repository.saveResponse(response);
  }
}

