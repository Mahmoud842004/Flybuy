import 'dart:io';
import 'package:image_picker/image_picker.dart';

class Camera {
  Future getimage() async {
    try {
      var pickedfile = await ImagePicker().getImage(source: ImageSource.gallery);
      if (pickedfile == null) {
        return null;
      } else {
        return File(pickedfile.path);
      }
    } catch (e) {
      print(e.toString());
      return e.toString();
    }
  }

}
