import 'package:flutter/material.dart';

class Logintextfield extends StatelessWidget {
  Logintextfield({
    @required this.size,
    @required this.controller,
    @required this.stringlenght,
    @required this.string,
  });

  final Size size;
  final TextEditingController controller;
  final int stringlenght;
  final String string;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.9,
      child: TextFormField(
        autofocus: false,
        decoration: InputDecoration(
          hintText: string,
          hintStyle: TextStyle(
            fontSize: 15,
            color: Theme.of(context).primaryColor,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 1.0),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Theme.of(context).primaryColor,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Theme.of(context).primaryColor,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
        controller: controller,
        validator: (string) {
          if (controller.text.length >= stringlenght) {
            return null;
          } else {
            return '$string must not less than of $stringlenght char';
          }
        },
      ),
    );
  }
}
