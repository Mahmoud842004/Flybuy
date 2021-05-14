import 'package:flutter/material.dart';
import 'package:fly_buy/screens/login_screens/login_screen-exports.dart';
import 'package:fly_buy/screens/user_home_screen/user_screen_export.dart';
import 'package:fly_buy/state_mangment/loginimagestate.dart';
import 'package:provider/provider.dart';

class Registerscreen extends StatefulWidget {
  final Size size;
  final bool isdriver;

  Registerscreen({@required this.size, @required this.isdriver});

  @override
  _RegisterscreenState createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final TextEditingController email = TextEditingController();

  final TextEditingController password = TextEditingController();

  final TextEditingController phone = TextEditingController();

  final TextEditingController name = TextEditingController();

  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var loginimagestate = Provider.of<Loginimagestate>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Form(
            key: formkey,
            child: Container(
              width: widget.size.width,
              height: widget.size.height,
              child: Column(
                children: [
                  Loginappbar(size: widget.size, issignin: false),
                  Hometext( text: 'Register', islogin: true),
                  widget.isdriver
                      ? Circleimage(
                          size: widget.size,
                          loginimagestate: loginimagestate,
                        )
                      : SizedBox.shrink(),
                  SizedBox(height: widget.size.height * 0.05),
                  Logintextfield(
                    size: widget.size,
                    controller: email,
                    stringlenght: 11,
                    string: 'Email',
                  ),
                  SizedBox(height: widget.size.height * 0.03),
                  Logintextfield(
                    size: widget.size,
                    controller: name,
                    stringlenght: 6,
                    string: 'Name',
                  ),
                  SizedBox(height: widget.size.height * 0.03),
                  Logintextfield(
                    size: widget.size,
                    controller: password,
                    stringlenght: 6,
                    string: 'Password',
                  ),
                  SizedBox(height: widget.size.height * 0.03),
                  Logintextfield(
                    size: widget.size,
                    controller: phone,
                    stringlenght: 11,
                    string: 'Phone number',
                  ),
                  SizedBox(height: widget.size.height * 0.07),
                  Loginbutton(
                    formkey: formkey,
                    email: email,
                    password: password,
                    size: widget.size,
                    isdriver: widget.isdriver,
                    phone: phone,
                    name: name,
                    image: loginimagestate.image,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
