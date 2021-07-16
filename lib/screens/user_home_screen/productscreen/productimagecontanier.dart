import 'package:flutter/material.dart';
import 'package:fly_buy/models/products.dart';
import 'package:fly_buy/services/services.dart';

class Productimagecontanier extends StatelessWidget {
  final Size size;
  final Products product;
  final String imageurl;
  final bool isvertical;
  const Productimagecontanier(
      {@required this.size,
      @required this.product,
      @required this.imageurl,
      @required this.isvertical});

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
            return Image.network(
              snapshot.data,
              errorBuilder: (context, widget, _) => Container(
                height: size.height * 0.3,
                width: size.width,
                color: Colors.grey,
              ),
              loadingBuilder: (context, widget, loadingprogress) {
                if (loadingprogress == null) {
                  return widget;
                }
                return SizedBox(
                  height: size.height * 0.3,
                  width: size.width,
                  child: Center(
                    child: Icon(
                      Icons.shopping_bag_rounded,
                      size: 30.0,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                );
              },
              fit: BoxFit.fill,
              width: size.width,
              height: size.height * 0.3,
              cacheWidth: (size.width).toInt(),
              cacheHeight: (size.height * 0.3).toInt(),
            );
          } else {
            return Container(
              width: size.width,
              height: size.height * 0.3,
              child: Icon(
                Icons.shopping_bag_rounded,
                color: Theme.of(context).primaryColor,
              ),
            );
          }
        },
      );
    }
  }
}
