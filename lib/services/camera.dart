import 'dart:io';
import 'package:image_picker/image_picker.dart';

class Camera {
  Future getimage() async {
    try {
      final pickedfile = await ImagePicker().getImage(source: ImageSource.gallery);
      if (pickedfile == null) {
        return null;
      } else {
        return File(pickedfile.path);
      }
    } catch (e) {
      return e.toString();
    }
  }

}
