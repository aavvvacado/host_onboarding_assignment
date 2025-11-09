import 'package:equatable/equatable.dart';

abstract class OnboardingQuestionState extends Equatable {
  const OnboardingQuestionState();

  @override
  List<Object?> get props => [];
}

class OnboardingQuestionInitial extends OnboardingQuestionState {
  final String text;
  final String? audioPath;
  final String? videoPath;
  final bool isRecordingAudio;
  final bool isRecordingVideo;
  final Duration recordingDuration;

  const OnboardingQuestionInitial({
    this.text = '',
    this.audioPath,
    this.videoPath,
    this.isRecordingAudio = false,
    this.isRecordingVideo = false,
    this.recordingDuration = Duration.zero,
  });

  OnboardingQuestionInitial copyWith({
    String? text,
    String? audioPath,
    String? videoPath,
    bool? isRecordingAudio,
    bool? isRecordingVideo,
    Duration? recordingDuration,
    bool clearAudioPath = false,
    bool clearVideoPath = false,
  }) {
    return OnboardingQuestionInitial(
      text: text ?? this.text,
      audioPath: clearAudioPath ? null : (audioPath ?? this.audioPath),
      videoPath: clearVideoPath ? null : (videoPath ?? this.videoPath),
      isRecordingAudio: isRecordingAudio ?? this.isRecordingAudio,
      isRecordingVideo: isRecordingVideo ?? this.isRecordingVideo,
      recordingDuration: recordingDuration ?? this.recordingDuration,
    );
  }

  @override
  List<Object?> get props => [
        text,
        audioPath,
        videoPath,
        isRecordingAudio,
        isRecordingVideo,
        recordingDuration,
      ];
}

