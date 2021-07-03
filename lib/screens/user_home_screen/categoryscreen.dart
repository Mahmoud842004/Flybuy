import 'package:flutter/material.dart';
import 'package:fly_buy/models/category.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/myappbar/myappbar.dart';
import 'package:fly_buy/screens/user_home_screen/productbox/productbox.dart';

class Categoryscreen extends StatelessWidget {
  final Size size;
  final List productdata;
  final Categories category;
  final Users userdata;
 const Categoryscreen({
    @required this.size,
    @required this.productdata,
    @required this.category,
    @required this.userdata,
  });

  List getcategorylist(Categories category, List productdata) {
   final List categorylist = [];
    for (var i = 0; i < productdata.length; i++) {
      if (productdata[i].type == category.name) {
        categorylist.add(productdata[i]);
      }
    }
    return categorylist;
  }

  @override
  Widget build(BuildContext context) {
    final categorylist = getcategorylist(category, productdata);
    return Scaffold(
      appBar: Myappbar(
        size: size,
        title: category.name,
        userdata: userdata,
        productsdata: productdata,
      ),
      body: ListView(
        children: [
          Container(
            width: size.width,
            height: size.height * 0.1,
            margin: EdgeInsets.symmetric(vertical: size.height * 0.03),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  'Result Found',
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 25,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                Text(
                  categorylist.length.toString(),
                  style: TextStyle(
                    color:Theme.of(context).primaryColor,
                    fontSize: 25,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: categorylist
                .map(
                  (e) => Productbox(
                    hasgesture: true,
                    size: size,
                    product: e,
                    productlist: productdata,
                    userdata: userdata,
                  ),
                )
                .toList(),
          )
        ],
      ),
    );
  }
}
