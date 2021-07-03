import 'package:flutter/material.dart';
import 'package:fly_buy/screens/login_screens/register_screen.dart';

class Loginleading extends StatelessWidget {
  final String label;
  final IconData icon;
  final Size size;

 const Loginleading.driver({
    this.label = "Register driver",
    this.icon = Icons.drive_eta,
    @required this.size,
  });

 const Loginleading.register({
    this.label = "Register",
    this.icon = Icons.login,
    @required this.size,
  });

 const Loginleading.login({
    this.label = "Login",
    this.icon = Icons.login_rounded,
    @required this.size,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: label == 'Login' ? size.width * 0.3 : size.width * 0.5,
      height: size.height * 0.1,
      child: TextButton.icon(
        onPressed: () {
          if (label == 'Login') {
            Navigator.pop(context);
          } else if (label == 'Register') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Registerscreen(size: size, isdriver: false);
                },
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Registerscreen(size: size, isdriver: true);
                },
              ),
            );
          }
        },
        icon: Icon(
          icon,
          color: Theme.of(context).primaryColorLight,
        ),
        label: Text(
          label,
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
