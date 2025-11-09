import 'package:equatable/equatable.dart';
import '../../domain/entities/experience_entity.dart';

abstract class ExperienceSelectionState extends Equatable {
  const ExperienceSelectionState();

  @override
  List<Object?> get props => [];
}

class ExperienceSelectionInitial extends ExperienceSelectionState {
  const ExperienceSelectionInitial();
}

class ExperienceSelectionLoading extends ExperienceSelectionState {
  const ExperienceSelectionLoading();
}

class ExperienceSelectionLoaded extends ExperienceSelectionState {
  final List<ExperienceEntity> experiences;
  final Set<int> selectedExperienceIds;
  final String text;

  const ExperienceSelectionLoaded({
    required this.experiences,
    required this.selectedExperienceIds,
    this.text = '',
  });

  ExperienceSelectionLoaded copyWith({
    List<ExperienceEntity>? experiences,
    Set<int>? selectedExperienceIds,
    String? text,
  }) {
    return ExperienceSelectionLoaded(
      experiences: experiences ?? this.experiences,
      selectedExperienceIds: selectedExperienceIds ?? this.selectedExperienceIds,
      text: text ?? this.text,
    );
  }

  @override
  List<Object?> get props => [experiences, selectedExperienceIds, text];
}

class ExperienceSelectionError extends ExperienceSelectionState {
  final String message;

  const ExperienceSelectionError(this.message);

  @override
  List<Object?> get props => [message];
}

