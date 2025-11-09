import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_response_model.freezed.dart';
part 'question_response_model.g.dart';

@freezed
class QuestionResponseModel with _$QuestionResponseModel {
  const factory QuestionResponseModel({
    required String text,
    String? audioPath,
    String? videoPath,
  }) = _QuestionResponseModel;

  factory QuestionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionResponseModelFromJson(json);
}

