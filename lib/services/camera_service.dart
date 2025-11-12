import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;
  int _cameraIndex = 1;

  CameraController? get controller => _controller;

  Future<void> initCamera(List<CameraDescription> cameras) async {
    final camera = cameras[_cameraIndex];
    _controller =
        CameraController(camera, ResolutionPreset.high, enableAudio: true);
    await _controller!.initialize();
  }

  Future<void> toggleCamera(List<CameraDescription> cameras) async {
    if (cameras.length < 2) return;
    _cameraIndex = _cameraIndex == 0 ? 1 : 0;
    await _controller?.dispose();
    await initCamera(cameras);
  }

  Future<XFile> takePicture() async {
    return await _controller!.takePicture();
  }

  Future<void> startRecording() async =>
      await _controller!.startVideoRecording();
  Future<XFile> stopRecording() async =>
      await _controller!.stopVideoRecording();

  void dispose() => _controller?.dispose();
}
