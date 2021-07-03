import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/comp_home_screen/comp_screen.dart';
import 'package:fly_buy/screens/driver_home_screen/driver_screen.dart';
import 'package:fly_buy/screens/user_home_screen/user_screen.dart';
import 'package:provider/provider.dart';

class Wholehomescreen extends StatelessWidget {
  final Size size;
 const Wholehomescreen({@required this.size});

  @override
  Widget build(BuildContext context) {
    final userprovider = Provider.of<Users>(context);
    final size = MediaQuery.of(context).size;
    if (userprovider == null) {
      return const Scaffold(backgroundColor: Colors.white);
    } else {
      if (userprovider.iscomp) {
        return Comphomescreen(size: size);
      } else if (userprovider.isdriver) {
        return Driverhomescreen(size: size,userdata:userprovider);
      } else {
        return Userhomescreen(size: size, userdata: userprovider);
      }
    }
  }
}
