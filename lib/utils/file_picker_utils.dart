import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class FilePickerUtils {
  FilePickerUtils._(); // private constructor

  static Future<File?> pickProfileImage({
    ImageSource source = ImageSource.gallery,
  }) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? file = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (file == null) return null;

      return File(file.path);
    } catch (e) {
      return null;
    }
  }

  static Future<File?> pickCertificate() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png', 'jpeg'],
    );

    if (result != null) {
      PlatformFile file = result.files.first;
      return File(file.path!);
    } else {
      return null;
      // User cancelled the picker
    }
  }
}
