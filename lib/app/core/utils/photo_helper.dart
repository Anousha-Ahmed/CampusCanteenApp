import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

class PhotoHelper {
  /// Gallery se chhoti, compress ki hui photo (Firestore ki 1MB limit ke andar)
  static Future<Uint8List?> pickFromGallery() async {
    final x = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
      maxHeight: 600,
      imageQuality: 60,
    );
    if (x == null) return null;
    return x.readAsBytes();
  }
}