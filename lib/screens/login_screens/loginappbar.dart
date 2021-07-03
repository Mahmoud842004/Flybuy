import 'package:flutter/material.dart';
import 'package:fly_buy/screens/login_screens/login_screen-exports.dart';

class Loginappbar extends StatelessWidget {
  final Size size;
  final bool issignin;
  const Loginappbar({@required this.size, @required this.issignin});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width,
      height: size.height * 0.09,
      color: Theme.of(context).primaryColor,
      child: Row(
          mainAxisAlignment: issignin
              ? MainAxisAlignment.spaceAround
              : MainAxisAlignment.start,
          children: issignin
              ? [
                  Loginleading.driver(size: size),
                  Loginleading.register(size: size),
                ]
              : [
                  Loginleading.login(size: size),
                ]),
    );
  }
}
