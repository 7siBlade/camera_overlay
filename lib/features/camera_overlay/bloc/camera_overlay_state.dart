import 'package:camera/camera.dart';
import 'package:equatable/equatable.dart';

class CameraOverlayState extends Equatable {
  final bool isInitialized;
  final bool isRecording;
  final XFile? overlayImage;
  final CameraController? controller;
  final String? message;

  const CameraOverlayState({
    this.isInitialized = false,
    this.isRecording = false,
    this.overlayImage,
    this.controller,
    this.message,
  });

  CameraOverlayState copyWith({
    bool? isInitialized,
    bool? isRecording,
    XFile? overlayImage,
    CameraController? controller,
    String? message,
  }) {
    return CameraOverlayState(
      isInitialized: isInitialized ?? this.isInitialized,
      isRecording: isRecording ?? this.isRecording,
      overlayImage: overlayImage ?? this.overlayImage,
      controller: controller ?? this.controller,
      message: message,
    );
  }

  @override
  List<Object?> get props =>
      [isInitialized, isRecording, overlayImage, controller, message];
}
