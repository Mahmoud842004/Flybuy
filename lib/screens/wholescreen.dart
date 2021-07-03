import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/screens/user_home_screen/hintsscreen.dart';
import 'package:fly_buy/screens/whole_home_screen.dart';
import 'package:provider/provider.dart';

class Wholescreen extends StatelessWidget {
  const Wholescreen();
  @override
  Widget build(BuildContext context) {
    final authprovider = Provider.of<User>(context);
    final size = MediaQuery.of(context).size;
    if (authprovider == null) {
      return Hintscreen(size: size);
    } else {
      return Wholehomescreen(size: size);
    }
  }
}
