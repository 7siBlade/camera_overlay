import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:media_gallery_saver/media_gallery_saver.dart';

class MediaSaverService {
  final _saver = MediaGallerySaver();

  Future<bool> saveImage(File file) async =>
      await _saver.saveMediaFromFile(file: file);

  Future<bool> saveVideo(XFile file) async {
    final originalPath = file.path;
    final newPath =
        originalPath.endsWith('.mp4') ? originalPath : '$originalPath.mp4';

    if (!File(newPath).existsSync()) {
      await File(originalPath).copy(newPath);
    }

    return await _saver.saveMediaFromFile(file: File(newPath));
  }
}
