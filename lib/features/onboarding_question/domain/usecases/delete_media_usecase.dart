import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/question_repository.dart';

class DeleteMediaUseCase {
  final QuestionRepository repository;

  DeleteMediaUseCase(this.repository);

  Future<Either<Failure, void>> deleteAudio(String filePath) async {
    return await repository.deleteAudioFile(filePath);
  }

  Future<Either<Failure, void>> deleteVideo(String filePath) async {
    return await repository.deleteVideoFile(filePath);
  }
}

