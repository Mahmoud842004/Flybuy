import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fly_buy/models/models.dart';

class Storage {
  FirebaseStorage storage = FirebaseStorage.instance;

  Storage();

  // function to get product image url
  Future getproductimage(String id) async {
    try {
          final String imageurl = await storage.ref().child(id).getDownloadURL();
    return imageurl;
    } catch (e) {
      return Errormodel(
        message: e.toString(),
      );
    }
  }

  // function to put driver image
  Future putdriverimage(String id, File file) async {
    try {
      await storage.ref().child('drivers').child(id).putFile(file);
    } catch (e) {
      return e.toString();
    }
  }

  Future getdriverimage(String id) async {
    try {
      final String imageurl =
          await storage.ref().child('drivers').child(id).getDownloadURL();
      return imageurl;
    } catch (e) {
      return Errormodel(message: e.message);
    }
  }
}
