import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/experience_entity.dart';
import '../../domain/usecases/get_experiences_usecase.dart';
import 'experience_selection_event.dart';
import 'experience_selection_state.dart';

class ExperienceSelectionBloc
    extends Bloc<ExperienceSelectionEvent, ExperienceSelectionState> {
  final GetExperiencesUseCase getExperiences;

  ExperienceSelectionBloc({required this.getExperiences})
    : super(const ExperienceSelectionInitial()) {
    on<LoadExperiences>(_onLoadExperiences);
    on<ToggleExperienceSelection>(_onToggleExperienceSelection);
    on<UpdateText>(_onUpdateText);
    on<NavigateToQuestion>(_onNavigateToQuestion);
  }

  Future<void> _onLoadExperiences(
    LoadExperiences event,
    Emitter<ExperienceSelectionState> emit,
  ) async {
    emit(const ExperienceSelectionLoading());

    final result = await getExperiences();

    result.fold(
      (failure) => emit(ExperienceSelectionError(failure.message)),
      (experiences) => emit(
        ExperienceSelectionLoaded(
          experiences: experiences,
          selectedExperienceIds: {},
        ),
      ),
    );
  }

  void _onToggleExperienceSelection(
    ToggleExperienceSelection event,
    Emitter<ExperienceSelectionState> emit,
  ) {
    if (state is ExperienceSelectionLoaded) {
      final currentState = state as ExperienceSelectionLoaded;
      final selectedIds = Set<int>.from(currentState.selectedExperienceIds);
      List<ExperienceEntity> reorderedExperiences = List.from(
        currentState.experiences,
      );

      // Toggle selection
      if (selectedIds.contains(event.experience.id)) {
        selectedIds.remove(event.experience.id);
      } else {
        selectedIds.add(event.experience.id);
        // When selecting: move the selected card to first index
        final selectedIndex = reorderedExperiences.indexWhere(
          (e) => e.id == event.experience.id,
        );
        if (selectedIndex > 0) {
          // Remove from current position and add to first
          final selectedExperience = reorderedExperiences.removeAt(
            selectedIndex,
          );
          reorderedExperiences.insert(0, selectedExperience);
        }
      }

      emit(
        currentState.copyWith(
          experiences: reorderedExperiences,
          selectedExperienceIds: selectedIds,
        ),
      );
    }
  }

  void _onUpdateText(UpdateText event, Emitter<ExperienceSelectionState> emit) {
    if (state is ExperienceSelectionLoaded) {
      final currentState = state as ExperienceSelectionLoaded;
      emit(currentState.copyWith(text: event.text));
    }
  }

  void _onNavigateToQuestion(
    NavigateToQuestion event,
    Emitter<ExperienceSelectionState> emit,
  ) {
    if (state is ExperienceSelectionLoaded) {
      final currentState = state as ExperienceSelectionLoaded;
      // Log the state
      debugPrint(
        'Selected Experience IDs: ${currentState.selectedExperienceIds}',
      );
      debugPrint('Text: ${currentState.text}');
      // Navigation will be handled by the UI layer
    }
  }
}
