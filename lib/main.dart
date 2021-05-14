import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/screens/wholescreen.dart';
import 'package:fly_buy/state_mangment/loginimagestate.dart';
import 'services/services.dart';
import 'package:provider/provider.dart';

main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        StreamProvider<User>.value(value: Auth().onauthchange),
        ChangeNotifierProvider<Loginimagestate>.value(value: Loginimagestate()),
      ],
      child: MaterialApp(
        title: 'Fly buy',
        home: Wholescreen(),
        theme: ThemeData(
          primaryColor: Color.fromRGBO(10, 9, 8, 1),
          accentColor: Color.fromRGBO(34, 51, 59, 1),
          primaryColorLight: Color.fromRGBO(234, 224, 213, 1),
        ),
      ),
    );
  }
}
