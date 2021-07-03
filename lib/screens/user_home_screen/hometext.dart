import 'package:flutter/material.dart';
class Hometext extends StatelessWidget {
  final String text;
  final bool islogin;
 const Hometext({@required this.text, @required this.islogin});

  @override
  Widget build(BuildContext context) {
    final size  = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.only(
        top: islogin ? size.height * 0.06 : size.height * 0.03,
        left: size.width * 0.05,
      ),
      child: Row(
        children: [
          Text(
            text,
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontSize: 30,
              fontWeight: islogin ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Container(
            width: size.width * 0.08,
            height: size.height * 0.02,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).accentColor,
            ),
          ),
        ],
      ),
    );

  }
}
