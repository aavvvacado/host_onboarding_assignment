import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../domain/repositories/question_repository.dart';
import '../../domain/usecases/delete_media_usecase.dart';
import '../../domain/usecases/save_question_response_usecase.dart';
import 'onboarding_question_event.dart';
import 'onboarding_question_state.dart';

class OnboardingQuestionBloc
    extends Bloc<OnboardingQuestionEvent, OnboardingQuestionState> {
  final SaveQuestionResponseUseCase saveResponse;
  final DeleteMediaUseCase deleteMedia;
  final QuestionRepository repository;

  AudioRecorder? _audioRecorder;
  Timer? _recordingTimer;
  String? _currentRecordingPath;
  DateTime? _recordingStartTime;
  StreamSubscription<Amplitude>? _amplitudeSubscription;
  DateTime? _videoRecordingStartTime;

  OnboardingQuestionBloc({
    required this.saveResponse,
    required this.deleteMedia,
    required this.repository,
  }) : super(const OnboardingQuestionInitial()) {
    _audioRecorder = AudioRecorder();
    on<UpdateText>(_onUpdateText);
    on<StartAudioRecording>(_onStartAudioRecording);
    on<StopAudioRecording>(_onStopAudioRecording);
    on<CancelAudioRecording>(_onCancelAudioRecording);
    on<DeleteAudio>(_onDeleteAudio);
    on<StartVideoRecording>(_onStartVideoRecording);
    on<StopVideoRecording>(_onStopVideoRecording);
    on<CancelVideoRecording>(_onCancelVideoRecording);
    on<DeleteVideo>(_onDeleteVideo);
    on<SaveResponse>(_onSaveResponse);
    on<TimerTick>(_onTimerTick);
  }

  void _onTimerTick(TimerTick event, Emitter<OnboardingQuestionState> emit) {
    if (state is OnboardingQuestionInitial) {
      final currentState = state as OnboardingQuestionInitial;
      // Update timer if actively recording audio or video
      if (currentState.isRecordingAudio && _recordingStartTime != null) {
        emit(currentState.copyWith(recordingDuration: event.duration));
      } else if (currentState.isRecordingVideo &&
          _videoRecordingStartTime != null) {
        final elapsed = DateTime.now().difference(_videoRecordingStartTime!);
        emit(currentState.copyWith(recordingDuration: elapsed));
      } else {
        // Stop timer if recording stopped
        _recordingTimer?.cancel();
        _recordingTimer = null;
        _recordingStartTime = null;
        _videoRecordingStartTime = null;
      }
    }
  }

  void _onUpdateText(UpdateText event, Emitter<OnboardingQuestionState> emit) {
    emit((state as OnboardingQuestionInitial).copyWith(text: event.text));
  }

  Future<void> _onStartAudioRecording(
    StartAudioRecording event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'audio_${DateTime.now().millisecondsSinceEpoch}.m4a';
      _currentRecordingPath = path.join(directory.path, fileName);

      if (await _audioRecorder!.hasPermission()) {
        await _audioRecorder!.start(
          const RecordConfig(),
          path: _currentRecordingPath!,
        );

        _recordingStartTime = DateTime.now();
        emit(
          (state as OnboardingQuestionInitial).copyWith(
            isRecordingAudio: true,
            recordingDuration: Duration.zero,
          ),
        );

        // Start timer - update duration every second
        _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
          if (_recordingStartTime != null) {
            final elapsed = DateTime.now().difference(_recordingStartTime!);
            // Dispatch timer tick event directly
            add(TimerTick(elapsed));
          } else {
            timer.cancel();
          }
        });

        // Subscribe to amplitude stream for realistic waveform
        _amplitudeSubscription = _audioRecorder!
            .onAmplitudeChanged(const Duration(milliseconds: 100))
            .listen((amplitude) {
              // Amplitude data available for waveform visualization
              // This will be used in the waveform widget
            });
      }
    } catch (e) {
      emit(
        (state as OnboardingQuestionInitial).copyWith(isRecordingAudio: false),
      );
    }
  }

  Future<void> _onStopAudioRecording(
    StopAudioRecording event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    try {
      final currentState = state as OnboardingQuestionInitial;
      final finalDuration = currentState.recordingDuration;

      _recordingTimer?.cancel();
      _recordingTimer = null;
      _recordingStartTime = null;
      _amplitudeSubscription?.cancel();
      _amplitudeSubscription = null;

      if (_currentRecordingPath != null) {
        await _audioRecorder!.stop();
        final result = await repository.saveAudioFile(_currentRecordingPath!);
        result.fold(
          (failure) => emit(currentState.copyWith(isRecordingAudio: false)),
          (savedPath) => emit(
            currentState.copyWith(
              isRecordingAudio: false,
              audioPath: savedPath,
              recordingDuration: finalDuration, // Preserve the final duration
            ),
          ),
        );
        _currentRecordingPath = null;
      }
    } catch (e) {
      emit(
        (state as OnboardingQuestionInitial).copyWith(isRecordingAudio: false),
      );
    }
  }

  void _onCancelAudioRecording(
    CancelAudioRecording event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    _recordingTimer?.cancel();
    _recordingTimer = null;
    _recordingStartTime = null;
    _audioRecorder?.stop();
    if (_currentRecordingPath != null) {
      // Delete the file
      repository.deleteAudioFile(_currentRecordingPath!);
      _currentRecordingPath = null;
    }
    emit(
      (state as OnboardingQuestionInitial).copyWith(
        isRecordingAudio: false,
        recordingDuration: Duration.zero,
      ),
    );
  }

  Future<void> _onDeleteAudio(
    DeleteAudio event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    final currentState = state as OnboardingQuestionInitial;

    // Stop any ongoing recording
    _recordingTimer?.cancel();
    _recordingTimer = null;
    _recordingStartTime = null;
    _amplitudeSubscription?.cancel();
    _amplitudeSubscription = null;

    // Stop recorder if it's recording
    try {
      if (await _audioRecorder?.isRecording() ?? false) {
        await _audioRecorder?.stop();
      }
    } catch (e) {
      // Ignore errors
    }

    if (currentState.audioPath != null) {
      final audioPath = currentState.audioPath;
      // Delete the file
      await deleteMedia.deleteAudio(audioPath!);
    }

    // Always emit new state with audioPath cleared and duration reset
    emit(
      currentState.copyWith(
        clearAudioPath: true,
        recordingDuration: Duration.zero,
        isRecordingAudio: false,
      ),
    );
  }

  void _onStartVideoRecording(
    StartVideoRecording event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    _videoRecordingStartTime = DateTime.now();
    emit(
      (state as OnboardingQuestionInitial).copyWith(
        isRecordingVideo: true,
        recordingDuration: Duration.zero,
      ),
    );

    // Start timer for video recording
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_videoRecordingStartTime != null) {
        final elapsed = DateTime.now().difference(_videoRecordingStartTime!);
        add(TimerTick(elapsed));
      } else {
        timer.cancel();
      }
    });
  }

  Future<void> _onStopVideoRecording(
    StopVideoRecording event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    final currentState = state as OnboardingQuestionInitial;
    final finalDuration = currentState.recordingDuration;

    _recordingTimer?.cancel();
    _recordingTimer = null;
    _videoRecordingStartTime = null;

    if (event.videoPath != null && event.videoPath!.isNotEmpty) {
      try {
        // Save video file through repository
        final result = await repository.saveVideoFile(event.videoPath!);
        result.fold(
          (failure) {
            debugPrint('Failed to save video: ${failure.message}');
            emit(currentState.copyWith(isRecordingVideo: false));
          },
          (savedPath) {
            debugPrint('Video saved successfully to: $savedPath');
            emit(
              currentState.copyWith(
                isRecordingVideo: false,
                videoPath: savedPath,
                recordingDuration: finalDuration,
              ),
            );
          },
        );
      } catch (e) {
        debugPrint('Error saving video: $e');
        emit(currentState.copyWith(isRecordingVideo: false));
      }
    } else {
      emit(currentState.copyWith(isRecordingVideo: false));
    }
  }

  void _onCancelVideoRecording(
    CancelVideoRecording event,
    Emitter<OnboardingQuestionState> emit,
  ) {
    _recordingTimer?.cancel();
    _recordingTimer = null;
    _videoRecordingStartTime = null;
    emit(
      (state as OnboardingQuestionInitial).copyWith(
        isRecordingVideo: false,
        recordingDuration: Duration.zero,
      ),
    );
  }

  Future<void> _onDeleteVideo(
    DeleteVideo event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    final currentState = state as OnboardingQuestionInitial;
    if (currentState.videoPath != null) {
      final videoPath = currentState.videoPath;
      // Delete the file
      await deleteMedia.deleteVideo(videoPath!);
    }
    // Always emit new state with videoPath cleared and duration reset
    emit(
      currentState.copyWith(
        clearVideoPath: true,
        recordingDuration: Duration.zero,
      ),
    );
  }

  Future<void> _onSaveResponse(
    SaveResponse event,
    Emitter<OnboardingQuestionState> emit,
  ) async {
    // Save response logic here
    // This would typically save to backend
    // The state is already available via the state getter
  }

  @override
  Future<void> close() {
    _recordingTimer?.cancel();
    _amplitudeSubscription?.cancel();
    _audioRecorder?.dispose();
    return super.close();
  }
}
