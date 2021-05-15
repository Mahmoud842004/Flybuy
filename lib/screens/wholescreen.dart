import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/screens/user_home_screen/hintsscreen.dart';
import 'package:fly_buy/screens/whole_home_screen.dart';
import 'package:fly_buy/services/services.dart';
import 'package:provider/provider.dart';

class Wholescreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var authprovider = Provider.of<User>(context);
    var size = MediaQuery.of(context).size;
    if (authprovider == null) {
      return Hintscreen(size: size);
    } else {
      return StreamProvider.value(
        value: Database(uid: authprovider.uid).userstream,
        child: Wholehomescreen(size: size),
      );
    }
  }
}

