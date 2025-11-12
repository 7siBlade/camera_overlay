import 'dart:io';
import 'package:camera/camera.dart';
import 'package:camera_overlay/features/camera_overlay/bloc/camera_overlay_bloc.dart';
import 'package:camera_overlay/features/camera_overlay/bloc/camera_overlay_event.dart';
import 'package:camera_overlay/features/camera_overlay/bloc/camera_overlay_state.dart';
import 'package:camera_overlay/features/camera_overlay/view/widget/camera_controls.dart';
import 'package:camera_overlay/services/camera_service.dart';
import 'package:camera_overlay/services/image_picker_service.dart';
import 'package:camera_overlay/services/media_saver_service.dart';
import 'package:camera_overlay/services/permission_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CameraOverlayScreen extends StatelessWidget {
  final List<CameraDescription> cameras;
  const CameraOverlayScreen({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CameraOverlayBloc(
        CameraService(),
        PermissionService(),
        MediaSaverService(),
        ImagePickerService(),
      )..add(InitializeCamera(cameras)),
      child: BlocConsumer<CameraOverlayBloc, CameraOverlayState>(
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
        builder: (context, state) {
          if (!state.isInitialized) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              title: const Text("Camera Overlay",
                  style: TextStyle(color: Colors.black)),
            ),
            body: Stack(
              fit: StackFit.expand,
              children: [
                CameraPreview(state.controller!),
                if (state.overlayImage != null)
                  Opacity(
                    opacity: 0.8,
                    child: Image.file(File(state.overlayImage!.path),
                        fit: BoxFit.cover),
                  ),
                CameraControls(
                  isRecording: state.isRecording,
                  onToggleCamera: () => context
                      .read<CameraOverlayBloc>()
                      .add(ToggleCamera(cameras)),
                  onPickImage: () =>
                      context.read<CameraOverlayBloc>().add(PickOverlayImage()),
                  onTakePhoto: () =>
                      context.read<CameraOverlayBloc>().add(TakePicture()),
                  onRecordVideo: () => context
                      .read<CameraOverlayBloc>()
                      .add(StartOrStopRecording(cameras)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
