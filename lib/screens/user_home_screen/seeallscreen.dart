import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/productbox/productbox.dart';

class Seeallscreen extends StatelessWidget {
  const Seeallscreen(
      {@required this.size,
      @required this.productlist,
      @required this.userdata});
  final Size size;
  final List productlist;
  final Users userdata;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: IconThemeData(
          color: Theme.of(context).primaryColorLight,
        ),
        title: Text(
          'Items ${productlist.length}',
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
          ),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(top: size.height * 0.05),
        itemBuilder: (context, index) {
          return Productbox(
            size: size,
            product: productlist[index],
            productlist: productlist,
            hasgesture: true,
            userdata: userdata,
          );
        },
        itemCount: productlist.length,
      ),
    );
  }
}
