import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/myappbar/actions.dart';

class Myappbar extends StatelessWidget with PreferredSizeWidget {
  final Size size;
  final String title;
  final Users userdata;
  final bool ishome;
  final dynamic productsdata;

  Myappbar({
    @required this.size,
    @required this.title,
    this.ishome = false,
    @required this.userdata,
    @required this.productsdata,
  });
  Myappbar.cartlist({
    @required this.size,
    this.title = 'Cart List',
    this.ishome = false,
    this.userdata,
    this.productsdata,
  });

  Myappbar.home({
    @required this.size,
    @required this.title,
    this.ishome = true,
    @required this.userdata,
    @required this.productsdata,
  });

  @override
  Size get preferredSize => Size.fromHeight(size.width>size.height?size.height*0.14:size.height * 0.08);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: IconThemeData(color: Theme.of(context).primaryColorLight),
      backgroundColor: Theme.of(context).primaryColor,
      title: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).primaryColorLight,
        ),
      ),
      actions: actions(
        userdata: userdata,
        size: size,
        ishome: ishome,
        context: context,
        productsdata: productsdata,
      ),
    );
  }
}
