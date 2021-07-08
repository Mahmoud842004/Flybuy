import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/seeallscreen.dart';

class Seeall extends StatelessWidget {
  const Seeall({
    @required this.size,
    @required this.productlist,
    @required this.userdata,
  });

  final Size size;
  final List productlist;
  final Users userdata;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: size.width * 0.7,
        top: size.height * 0.005,
        bottom: size.height * 0.01,
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Seeallscreen(
                  size: size,
                  productlist: productlist,
                  userdata: userdata,
                );
              },
            ),
          );
        },
        child: Text(
          'See all',
          style: TextStyle(
            color: Colors.blue[300],
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
