import 'package:flutter/material.dart';

class Imagebanner extends StatefulWidget {
  final String imagename;

 const Imagebanner({@required this.imagename});

  @override
  _ImagebannerState createState() => _ImagebannerState();
}

class _ImagebannerState extends State<Imagebanner> {

  @override
  Widget build(BuildContext context) {
    return Image.asset(widget.imagename, fit: BoxFit.fill);
  }
}
