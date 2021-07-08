import 'package:flutter/material.dart';
import 'package:fly_buy/models/users.dart';
import 'package:fly_buy/screens/comp_home_screen/comp_screen.dart';
import 'package:fly_buy/screens/driver_home_screen/driver_screen.dart';
import 'package:fly_buy/screens/user_home_screen/user_screen.dart';
import 'package:provider/provider.dart';

class Wholehomescreen extends StatelessWidget {
  const Wholehomescreen();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final user = Provider.of<Users>(context);
    if (user != null) {
      if (user.isdriver) {
        return Driverhomescreen(size: size, userdata: user);
      } else if (user.iscomp) {
        return Comphomescreen(size: size);
      } else {
        return Userhomescreen(size: size, userdata: user);
      }
    } else {
      return Scaffold(
        body: Center(
          child: SizedBox(
            child: CircularProgressIndicator(
              backgroundColor: Colors.grey,
              valueColor: AlwaysStoppedAnimation(
                Theme.of(context).primaryColor,
              ),
            ),
          ),
        ),
      );
    }
  }
}
