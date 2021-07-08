import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/wholescreen.dart';
import 'package:fly_buy/state_mangment/loginimagestate.dart';
import 'package:provider/provider.dart';

import 'services/services.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Auth().auth.currentUser;
    return MultiProvider(
      providers: [
        Provider<User>.value(value: user),
        StreamProvider<Users>.value(value: Database(uid: user?.uid).userstream),
        ChangeNotifierProvider<Loginimagestate>.value(value: Loginimagestate()),
      ],
      child: MaterialApp(
        title: 'Fly buy',
        home: Wholescreen(),
        theme: ThemeData(
          primaryColor: const Color.fromRGBO(10, 9, 8, 1),
          accentColor: const Color.fromRGBO(34, 51, 59, 1),
          primaryColorLight: const Color.fromRGBO(234, 224, 213, 1),
        ),
      ),
    );
  }
}
