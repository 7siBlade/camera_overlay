import 'package:camera/camera.dart';
import 'package:equatable/equatable.dart';

abstract class CameraOverlayEvent extends Equatable {
  const CameraOverlayEvent();

  @override
  List<Object?> get props => [];
}

class InitializeCamera extends CameraOverlayEvent {
  final List<CameraDescription> cameras;
  const InitializeCamera(this.cameras);
}

class ToggleCamera extends CameraOverlayEvent {
  final List<CameraDescription> cameras;
  const ToggleCamera(this.cameras);
}

class PickOverlayImage extends CameraOverlayEvent {}

class TakePicture extends CameraOverlayEvent {}

class StartOrStopRecording extends CameraOverlayEvent {
  final List<CameraDescription> cameras;
  const StartOrStopRecording(this.cameras);
}
