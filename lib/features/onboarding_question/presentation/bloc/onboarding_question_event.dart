import 'package:equatable/equatable.dart';

abstract class OnboardingQuestionEvent extends Equatable {
  const OnboardingQuestionEvent();

  @override
  List<Object?> get props => [];
}

class UpdateText extends OnboardingQuestionEvent {
  final String text;

  const UpdateText(this.text);

  @override
  List<Object?> get props => [text];
}

class StartAudioRecording extends OnboardingQuestionEvent {
  const StartAudioRecording();
}

class StopAudioRecording extends OnboardingQuestionEvent {
  const StopAudioRecording();
}

class CancelAudioRecording extends OnboardingQuestionEvent {
  const CancelAudioRecording();
}

class DeleteAudio extends OnboardingQuestionEvent {
  const DeleteAudio();
}

class StartVideoRecording extends OnboardingQuestionEvent {
  const StartVideoRecording();
}

class StopVideoRecording extends OnboardingQuestionEvent {
  final String? videoPath;

  const StopVideoRecording({this.videoPath});
  
  @override
  List<Object?> get props => [videoPath];
}

class CancelVideoRecording extends OnboardingQuestionEvent {
  const CancelVideoRecording();
}

class DeleteVideo extends OnboardingQuestionEvent {
  const DeleteVideo();
}

class SaveResponse extends OnboardingQuestionEvent {
  const SaveResponse();
}

class TimerTick extends OnboardingQuestionEvent {
  final Duration duration;

  const TimerTick(this.duration);

  @override
  List<Object?> get props => [duration];
}

