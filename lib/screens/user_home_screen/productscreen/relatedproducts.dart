import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/productbox/productbox.dart';

class Relatedproducts extends StatelessWidget {
  final Size size;
  final Products product;
  final List productlist;
  final Users userdata;

 const Relatedproducts({
    @required this.size,
    @required this.product,
    @required this.productlist,
    @required this.userdata,
  });

  List getrelatedlist(List productlist) {
   final List ourlist = [];
    int number = 0;
    for (var i = 0; i < productlist.length; i++) {
      if (number <= 10) {
        if (product.name != productlist[i].name) {
          if (productlist[i].type == product.type) {
            ourlist.add(productlist[i]);
            number++;
          }
        }
      }
    }
    return ourlist;
  }

  @override
  Widget build(BuildContext context) {
   final List relatedlist = getrelatedlist(productlist);
    return SizedBox(
      width: size.width,
      height: size.height * 0.5,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: relatedlist.map((e) {
          return Productbox.vertical(
            size: size,
            product: e,
            userdata: userdata,
            productlist: productlist,
            hasgesture: true,
          );
        }).toList(),
      ),
    );
  }
}
