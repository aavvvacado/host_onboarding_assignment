import 'package:equatable/equatable.dart';
import '../../domain/entities/experience_entity.dart';

abstract class ExperienceSelectionEvent extends Equatable {
  const ExperienceSelectionEvent();

  @override
  List<Object?> get props => [];
}

class LoadExperiences extends ExperienceSelectionEvent {
  const LoadExperiences();
}

class ToggleExperienceSelection extends ExperienceSelectionEvent {
  final ExperienceEntity experience;

  const ToggleExperienceSelection(this.experience);

  @override
  List<Object?> get props => [experience];
}

class UpdateText extends ExperienceSelectionEvent {
  final String text;

  const UpdateText(this.text);

  @override
  List<Object?> get props => [text];
}

class NavigateToQuestion extends ExperienceSelectionEvent {
  const NavigateToQuestion();
}

