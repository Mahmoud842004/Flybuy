import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';

class Pricewidget extends StatelessWidget {
  Pricewidget({
    @required this.size,
    @required this.product,
    this.inproductscreen = false,
  });

  Pricewidget.productscreen(
      {@required this.size,
      @required this.product,
      this.inproductscreen = true});

  final Size size;
  final Products product;
  final bool inproductscreen;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: inproductscreen
          ? EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: size.height * 0.035,
            )
          : EdgeInsets.zero,
      width: inproductscreen ? size.width : size.width * 0.4,
      child: Row(
        mainAxisAlignment: inproductscreen
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.spaceAround,
        children: [
          Text(
            'USD ${product.getprice()}',
            style: TextStyle(
              color: Theme.of(context).accentColor,
              fontSize: inproductscreen ? 30 : 15,
            ),
          ),
          product.discount!=0
              ? Text(
                  '${product.discount} %',
                  style: TextStyle(
                    color: Colors.red[400],
                    fontSize: 15,
                  ),
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
