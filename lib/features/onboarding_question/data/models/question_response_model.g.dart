// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuestionResponseModelImpl _$$QuestionResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$QuestionResponseModelImpl(
  text: json['text'] as String,
  audioPath: json['audioPath'] as String?,
  videoPath: json['videoPath'] as String?,
);

Map<String, dynamic> _$$QuestionResponseModelImplToJson(
  _$QuestionResponseModelImpl instance,
) => <String, dynamic>{
  'text': instance.text,
  'audioPath': instance.audioPath,
  'videoPath': instance.videoPath,
};
