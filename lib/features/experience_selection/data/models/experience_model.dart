import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/experience_entity.dart';

part 'experience_model.freezed.dart';
part 'experience_model.g.dart';

@freezed
class ExperienceModel with _$ExperienceModel {
  const factory ExperienceModel({
    required int id,
    required String name,
    String? tagline,
    required String description,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'image_url') required String imageUrl,
    // ignore: invalid_annotation_target
    @JsonKey(name: 'icon_url') required String iconUrl,
    int? order,
  }) = _ExperienceModel;

  factory ExperienceModel.fromJson(Map<String, dynamic> json) =>
      _$ExperienceModelFromJson(json);
}

extension ExperienceModelExtension on ExperienceModel {
  ExperienceEntity toEntity() {
    return ExperienceEntity(
      id: id,
      name: name,
      tagline: tagline ?? '',
      description: description,
      imageUrl: imageUrl,
      iconUrl: iconUrl,
      order: order ?? 0,
    );
  }
}
