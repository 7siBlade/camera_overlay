import 'package:flutter/material.dart';
import 'record_button.dart';

class CameraControls extends StatelessWidget {
  final bool isRecording;
  final VoidCallback onToggleCamera;
  final VoidCallback onPickImage;
  final VoidCallback onTakePhoto;
  final VoidCallback onRecordVideo;

  const CameraControls({
    super.key,
    required this.isRecording,
    required this.onToggleCamera,
    required this.onPickImage,
    required this.onTakePhoto,
    required this.onRecordVideo,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 30,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
              icon: const Icon(Icons.cameraswitch, size: 40),
              onPressed: onToggleCamera),
          IconButton(
              icon: const Icon(Icons.add_circle_outline, size: 40),
              onPressed: onPickImage),
          RecordButton(isRecording: isRecording, onTap: onRecordVideo),
          IconButton(
              icon: const Icon(Icons.photo_outlined, size: 40),
              onPressed: onTakePhoto),
        ],
      ),
    );
  }
}
