import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fly_buy/services/services.dart';
import 'package:fly_buy/state_mangment/loginimagestate.dart';

class Circleimage extends StatefulWidget {
  final Size size;
  final Loginimagestate loginimagestate;

 const Circleimage({@required this.size, @required this.loginimagestate});

  @override
  _CircleimageState createState() => _CircleimageState();
}

class _CircleimageState extends State<Circleimage> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (widget.loginimagestate.image == null) {
          final file = await Camera().getimage();
          if (file.runtimeType == String) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: file),
            );
          } else if (file == null) {
            return;
          } else {
            widget.loginimagestate.setimiage(file);
          }
        } else {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                content: Container(
                  width: widget.size.width * 0.4,
                  height: widget.size.width * 0.2,
                  alignment: Alignment.center,
                  child: Image.file(
                    widget.loginimagestate.image,
                    fit: BoxFit.fill,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () async {
                      final file = await Camera().getimage();
                      if (file.runtimeType == String) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: file),
                        );
                      } else if (file == null) {
                        return;
                      } else {
                        widget.loginimagestate.setimiage(file);
                      }
                    },
                    child:const Text('Change'),
                  ),
                ],
              );
            },
          );
        }
      },
      child: widget.loginimagestate.image == null
          ? Container(
              margin:const EdgeInsets.only(top: 20),
              child: CircleAvatar(
                backgroundColor: Theme.of(context).accentColor,
                radius: 40.0,
                child:const Icon(Icons.camera_alt),
              ),
            )
          : Container(
              margin:const EdgeInsets.only(top: 20),
              child: CircleAvatar(
                radius: 50.0,
                backgroundImage: FileImage(widget.loginimagestate.image),
              ),
            ),
    );
  }
}
