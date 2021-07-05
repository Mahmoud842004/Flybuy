import 'package:flutter/material.dart';
import 'package:fly_buy/models/products.dart';
import 'package:fly_buy/services/services.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Productimagecontanier extends StatelessWidget {
  final Size size;
  final Products product;
  final String imageurl;
  final bool isvertical;
  const Productimagecontanier(
      {@required this.size, @required this.product, @required this.imageurl,@required this.isvertical});

  @override
  Widget build(BuildContext context) {
    if (imageurl != null) {
      return Hero(
        tag: product.name,
        child: Image.network(
          imageurl,
          fit: BoxFit.fill,
          width: size.width,
          height: size.height * 0.3,
          cacheHeight: (size.height * 0.2).toInt(),
          cacheWidth: isvertical
              ? (size.width * 0.6).toInt()
              : (size.width * 0.45).toInt(),
        ),
      );
    } else {
      return FutureBuilder(
        future: Storage().getproductimage(product.id),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            return Hero(
              tag: product.id,
              child: Image.network(
                snapshot.data,
                fit: BoxFit.fill,
                width: size.width,
                height: size.height * 0.3,
                cacheWidth: (size.width).toInt(),
                cacheHeight: (size.height * 0.3).toInt(),
              ),
            );
          } else {
            return Container(
              width: size.width,
              height: size.height * 0.3,
              child: JumpingDotsProgressIndicator(
                fontSize: 30,
                color: Colors.black,
                numberOfDots: 3,
                dotSpacing: 3,
                milliseconds: 300,
              ),
            );
          }
        },
      );
    }
  }
}
