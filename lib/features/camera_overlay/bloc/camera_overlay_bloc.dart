import 'dart:io';
import 'package:camera_overlay/services/camera_service.dart';
import 'package:camera_overlay/services/image_picker_service.dart';
import 'package:camera_overlay/services/media_saver_service.dart';
import 'package:camera_overlay/services/permission_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'camera_overlay_event.dart';
import 'camera_overlay_state.dart';

class CameraOverlayBloc extends Bloc<CameraOverlayEvent, CameraOverlayState> {
  final CameraService _cameraService;
  final PermissionService _permissionService;
  final MediaSaverService _mediaSaver;
  final ImagePickerService _imagePicker;

  CameraOverlayBloc(
    this._cameraService,
    this._permissionService,
    this._mediaSaver,
    this._imagePicker,
  ) : super(const CameraOverlayState()) {
    on<InitializeCamera>(_onInitializeCamera);
    on<ToggleCamera>(_onToggleCamera);
    on<PickOverlayImage>(_onPickOverlayImage);
    on<TakePicture>(_onTakePicture);
    on<StartOrStopRecording>(_onStartOrStopRecording);
  }

  Future<void> _onInitializeCamera(
      InitializeCamera event, Emitter<CameraOverlayState> emit) async {
    final granted = await _permissionService.requestPermissions();
    if (!granted) {
      emit(state.copyWith(message: "Нет доступа к камере"));
      return;
    }

    await _cameraService.initCamera(event.cameras);
    emit(state.copyWith(
      controller: _cameraService.controller,
      isInitialized: true,
    ));
  }

  Future<void> _onToggleCamera(
      ToggleCamera event, Emitter<CameraOverlayState> emit) async {
    await _cameraService.toggleCamera(event.cameras);
    emit(state.copyWith(controller: _cameraService.controller));
  }

  Future<void> _onPickOverlayImage(
      PickOverlayImage event, Emitter<CameraOverlayState> emit) async {
    final picked = await _imagePicker.pickImage();
    if (picked != null) {
      emit(state.copyWith(overlayImage: picked));
    }
  }

  Future<void> _onTakePicture(
      TakePicture event, Emitter<CameraOverlayState> emit) async {
    final file = await _cameraService.takePicture();
    final success = await _mediaSaver.saveImage(File(file.path));

    emit(state.copyWith(
      message: success ? "Фото сохранено" : "Ошибка сохранения фото",
    ));
  }

  Future<void> _onStartOrStopRecording(
      StartOrStopRecording event, Emitter<CameraOverlayState> emit) async {
    if (state.isRecording) {
      final file = await _cameraService.stopRecording();
      final success = await _mediaSaver.saveVideo(file);
      emit(state.copyWith(
        isRecording: false,
        message: success ? "Видео сохранено" : "Ошибка сохранения видео",
      ));
    } else {
      await _cameraService.startRecording();
      emit(state.copyWith(isRecording: true));
    }
  }

  @override
  Future<void> close() {
    _cameraService.dispose();
    return super.close();
  }
}
