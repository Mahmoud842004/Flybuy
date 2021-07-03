import 'package:flutter/material.dart';

class Appdivider extends StatelessWidget {
  const Appdivider({
    @required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Theme.of(context).accentColor,
      height: size.height * 0.02,
      thickness: 4,
      indent: size.width * 0.05,
      endIndent: size.width * 0.05,
    );
  }
}
