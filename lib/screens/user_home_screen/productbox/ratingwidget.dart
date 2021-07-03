import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';

class Ratingwidget extends StatelessWidget {
  const Ratingwidget({
    Key key,
    @required this.size,
    @required this.product,
    this.inproductscreen = false,
  }) : super(key: key);

  const Ratingwidget.productscreen(
      {@required this.size,
      @required this.product,
      this.inproductscreen = true});

  final Size size;
  final Products product;
  final bool inproductscreen;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: inproductscreen
          ? EdgeInsets.only(left: size.width * 0.05, top: size.height * 0.04)
          : EdgeInsets.zero,
      child: Builder(builder: (context) {
        if (product.getrating() == 0) {
          precacheImage(const AssetImage('lib/assets/zerostar.jpeg'), context);
          return Image.asset(
            'lib/assets/zerostar.jpeg',
            fit: BoxFit.fill,
            height: inproductscreen ? size.height * 0.05 : size.height * 0.03,
            width: inproductscreen ? size.width * 0.5 : size.width * 0.32,
          );
        } else if (product.getrating() == 1) {
          precacheImage(const AssetImage('lib/assets/onestar.jpeg'), context);
          return Image.asset(
            'lib/assets/onestar.jpeg',
            fit: BoxFit.fill,
            height: inproductscreen ? size.height * 0.05 : size.height * 0.03,
            width: inproductscreen ? size.width * 0.5 : size.width * 0.32,
          );
        } else if (product.getrating() == 2) {
          precacheImage(const AssetImage('lib/assets/twostar.jpeg'), context);
          return Image.asset(
            'lib/assets/twostar.jpeg',
            fit: BoxFit.fill,
            height: inproductscreen ? size.height * 0.05 : size.height * 0.03,
            width: inproductscreen ? size.width * 0.5 : size.width * 0.32,
          );
        } else if (product.getrating() == 3) {
          precacheImage(const AssetImage('lib/assets/threestar.jpeg'), context);
          return Image.asset(
            'lib/assets/threestar.jpeg',
            fit: BoxFit.fill,
            height: inproductscreen ? size.height * 0.05 : size.height * 0.03,
            width: inproductscreen ? size.width * 0.5 : size.width * 0.32,
          );
        } else if (product.getrating() == 4) {
          precacheImage(const AssetImage('lib/assets/fourstar.jpeg'), context);
          return Image.asset(
            'lib/assets/fourstar.jpeg',
            fit: BoxFit.fill,
            height: inproductscreen ? size.height * 0.05 : size.height * 0.03,
            width: inproductscreen ? size.width * 0.5 : size.width * 0.32,
          );
        } else {
          precacheImage(const AssetImage('lib/assets/fivestar.jpeg'), context);
          return Image.asset(
            'lib/assets/fivestar.jpeg',
            fit: BoxFit.fill,
            height: inproductscreen ? size.height * 0.05 : size.height * 0.03,
            width: inproductscreen ? size.width * 0.5 : size.width * 0.32,
          );
        }
      }),
    );
  }
}
