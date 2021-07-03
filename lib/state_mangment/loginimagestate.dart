import 'dart:io';
import 'package:flutter/material.dart';

class Loginimagestate with ChangeNotifier {
  File image;

 void setimiage(File file) {
    image = file;
    notifyListeners();
  }
}
