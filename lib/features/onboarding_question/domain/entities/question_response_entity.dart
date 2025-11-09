import 'package:equatable/equatable.dart';

class QuestionResponseEntity extends Equatable {
  final String text;
  final String? audioPath;
  final String? videoPath;

  const QuestionResponseEntity({
    required this.text,
    this.audioPath,
    this.videoPath,
  });

  @override
  List<Object?> get props => [text, audioPath, videoPath];
}

