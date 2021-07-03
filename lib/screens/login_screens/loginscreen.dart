import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fly_buy/screens/login_screens/login_screen-exports.dart';
import 'package:fly_buy/screens/user_home_screen/hometext.dart';

class Loginscreen extends StatefulWidget {
  final Size size;

  const Loginscreen({@required this.size});

  @override
  _LoginscreenState createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  final TextEditingController email = TextEditingController();

  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: ListView(
        children: [
          Form(
            key: formkey,
            child: SizedBox(
              width: widget.size.width,
              height: widget.size.height,
              child: Column(
                children: [
                  Loginappbar(size: widget.size, issignin: true),
                  const Hometext(text: 'Sign up', islogin: true),
                  SizedBox(height: widget.size.height * 0.08),
                  Logintextfield(
                    size: widget.size,
                    controller: email,
                    stringlenght: 11,
                    string: 'Email',
                  ),
                  SizedBox(height: widget.size.height * 0.03),
                  Logintextfield(
                    size: widget.size,
                    controller: password,
                    stringlenght: 6,
                    string: 'Password',
                  ),
                  SizedBox(height: widget.size.height * 0.1),
                  Loginbutton(
                    formkey: formkey,
                    email: email,
                    password: password,
                    size: widget.size,
                  ),
                  SizedBox(height: widget.size.height * 0.05),
                  Signinwithgooglebotton(size: widget.size),
                ],
              ),
            ),
          ),
        ],
      )),
    );
  }
}
