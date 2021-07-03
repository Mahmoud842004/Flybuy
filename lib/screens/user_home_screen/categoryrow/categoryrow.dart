import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/categoryrow/categorybox.dart';
import 'package:fly_buy/screens/user_home_screen/user_screen_export.dart';
export 'seeall.dart';

class Categoryrow extends StatelessWidget {
  final Size size;
  final List productsdata;
  final Users userdata;
  final List categories = [
    Categories(name: 'Health&Beuty', image: 'lib/assets/health&beuty.jpg'),
    Categories(name: 'Books', image: 'lib/assets/books.jpg'),
    Categories(name: 'Fashion', image: 'lib/assets/fashion.jpg'),
    Categories(name: 'Electronics', image: 'lib/assets/electronics.jpg'),
  ];
  Categoryrow({
    @required this.size,
    @required this.productsdata,
    @required this.userdata,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height * 0.28,
      width: size.width,
      child: Column(
        children: [
          Hometext(text: 'Categories', islogin: false),
          Container(
            width: size.width,
            height: size.height * 0.17,
            padding: const EdgeInsets.only(
              top: 40,
              right: 5,
              left: 5,
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Categorybox(
                  size: size,
                  productsdata: productsdata,
                  userdata:userdata,
                  category:categories[index]
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
