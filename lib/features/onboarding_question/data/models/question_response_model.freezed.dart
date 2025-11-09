// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuestionResponseModel _$QuestionResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _QuestionResponseModel.fromJson(json);
}

/// @nodoc
mixin _$QuestionResponseModel {
  String get text => throw _privateConstructorUsedError;
  String? get audioPath => throw _privateConstructorUsedError;
  String? get videoPath => throw _privateConstructorUsedError;

  /// Serializes this QuestionResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionResponseModelCopyWith<QuestionResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionResponseModelCopyWith<$Res> {
  factory $QuestionResponseModelCopyWith(
    QuestionResponseModel value,
    $Res Function(QuestionResponseModel) then,
  ) = _$QuestionResponseModelCopyWithImpl<$Res, QuestionResponseModel>;
  @useResult
  $Res call({String text, String? audioPath, String? videoPath});
}

/// @nodoc
class _$QuestionResponseModelCopyWithImpl<
  $Res,
  $Val extends QuestionResponseModel
>
    implements $QuestionResponseModelCopyWith<$Res> {
  _$QuestionResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? audioPath = freezed,
    Object? videoPath = freezed,
  }) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            audioPath: freezed == audioPath
                ? _value.audioPath
                : audioPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            videoPath: freezed == videoPath
                ? _value.videoPath
                : videoPath // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuestionResponseModelImplCopyWith<$Res>
    implements $QuestionResponseModelCopyWith<$Res> {
  factory _$$QuestionResponseModelImplCopyWith(
    _$QuestionResponseModelImpl value,
    $Res Function(_$QuestionResponseModelImpl) then,
  ) = __$$QuestionResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, String? audioPath, String? videoPath});
}

/// @nodoc
class __$$QuestionResponseModelImplCopyWithImpl<$Res>
    extends
        _$QuestionResponseModelCopyWithImpl<$Res, _$QuestionResponseModelImpl>
    implements _$$QuestionResponseModelImplCopyWith<$Res> {
  __$$QuestionResponseModelImplCopyWithImpl(
    _$QuestionResponseModelImpl _value,
    $Res Function(_$QuestionResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? audioPath = freezed,
    Object? videoPath = freezed,
  }) {
    return _then(
      _$QuestionResponseModelImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        audioPath: freezed == audioPath
            ? _value.audioPath
            : audioPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        videoPath: freezed == videoPath
            ? _value.videoPath
            : videoPath // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionResponseModelImpl implements _QuestionResponseModel {
  const _$QuestionResponseModelImpl({
    required this.text,
    this.audioPath,
    this.videoPath,
  });

  factory _$QuestionResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionResponseModelImplFromJson(json);

  @override
  final String text;
  @override
  final String? audioPath;
  @override
  final String? videoPath;

  @override
  String toString() {
    return 'QuestionResponseModel(text: $text, audioPath: $audioPath, videoPath: $videoPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionResponseModelImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
            (identical(other.videoPath, videoPath) ||
                other.videoPath == videoPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, text, audioPath, videoPath);

  /// Create a copy of QuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionResponseModelImplCopyWith<_$QuestionResponseModelImpl>
  get copyWith =>
      __$$QuestionResponseModelImplCopyWithImpl<_$QuestionResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionResponseModelImplToJson(this);
  }
}

abstract class _QuestionResponseModel implements QuestionResponseModel {
  const factory _QuestionResponseModel({
    required final String text,
    final String? audioPath,
    final String? videoPath,
  }) = _$QuestionResponseModelImpl;

  factory _QuestionResponseModel.fromJson(Map<String, dynamic> json) =
      _$QuestionResponseModelImpl.fromJson;

  @override
  String get text;
  @override
  String? get audioPath;
  @override
  String? get videoPath;

  /// Create a copy of QuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionResponseModelImplCopyWith<_$QuestionResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
