import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  Future<bool> requestPermissions() async {
    await [
      Permission.camera,
      Permission.storage,
      Permission.photos,
      Permission.microphone,
    ].request();

    return await Permission.camera.isGranted;
  }
}
