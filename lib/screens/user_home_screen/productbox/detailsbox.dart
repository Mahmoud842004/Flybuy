import 'package:flutter/material.dart';
import 'productboxexport.dart';
import 'package:fly_buy/models/products.dart';

class Detailsbox extends StatelessWidget {
  Detailsbox({
    @required this.product,
    @required this.size,
  });

  final Size size;
  final Products product;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.2,
      width: size.width * 0.43,
      padding: EdgeInsets.only(left: size.width * 0.03),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Productname(size: size, product: product),
          Ratingwidget(size: size, product: product),
          Pricewidget(size: size, product: product),
        ],
      ),
    );
  }
}
