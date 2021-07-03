import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fly_buy/main.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/services/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Loginbutton extends StatefulWidget {
  const Loginbutton({
    @required this.formkey,
    @required this.email,
    @required this.password,
    @required this.size,
    this.phone,
    this.isdriver,
    this.image,
    this.name,
  });

  final GlobalKey<FormState> formkey;
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController phone;
  final Size size;
  final bool isdriver;
  final File image;
  final TextEditingController name;

  @override
  _LoginbuttonState createState() => _LoginbuttonState();
}

class _LoginbuttonState extends State<Loginbutton> {
  Users users;
  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (widget.formkey.currentState.validate()) {
          var result;
          if (widget.phone == null) {
            setState(() {
              isloading = true;
            });
            result = await Auth().signin(
                email: widget.email.text, password: widget.password.text);
          } else {
            if (widget.isdriver && widget.image == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('You must put an image'),
                  backgroundColor: Colors.grey,
                ),
              );
              return;
            }
            users = Users(
                name: widget.name.text,
                phone: widget.phone.text,
                isavalable: false,
                iscomp: widget.email.text == 'bodyashhegab@gmail.com' &&
                        widget.password.text == 'shothgg78'
                    ? true
                    : false,
                isdriver: widget.isdriver ?? false,
                orderlist: [],
                location: widget.isdriver ? const LatLng(0, 0) : null);
            setState(() {
              isloading = true;
            });
            result = await Auth().newuser(
              widget.email.text,
              widget.password.text,
              users,
              widget.image,
            );
          }
          if (result.runtimeType == String) {
            setState(() {
              isloading = false;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: const Duration(seconds: 10),
                content: Text(
                  result,
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                ),
                backgroundColor: Colors.grey,
              ),
            );
          } else {
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
              builder: (context) {
                return MyApp();
              },
            ), (route) => false);
          }
        }
      },
      child: Container(
        alignment: Alignment.center,
        width: widget.size.width * 0.4,
        height: widget.size.height * 0.06,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Theme.of(context).accentColor,
        ),
        child: isloading
            ? SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 5,
                  backgroundColor: Theme.of(context).primaryColorLight,
                ),
              )
            : Text(
                widget.phone == null ? 'Sign in' : 'Sign up',
                style: TextStyle(
                  color: Theme.of(context).primaryColorLight,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}
