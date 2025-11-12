import 'package:camera/camera.dart';
import 'package:camera_overlay/features/camera_overlay/view/screens/camera_overlay_screen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  final List<CameraDescription> cameras;
  const App({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Camera Overlay Demo',
      theme: ThemeData.dark(),
      home: CameraOverlayScreen(cameras: cameras),
    );
  }
}
