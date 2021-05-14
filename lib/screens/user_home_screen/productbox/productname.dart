import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';

class Productname extends StatelessWidget {
  const Productname({
    Key key,
    @required this.size,
    @required this.product,
  }) : super(key: key);

  final Size size;
  final Products product;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.32,
      child: Text(
        product.name.toString(),
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontSize: 20,
        ),
        maxLines: 2,
      ),
    );
  }
}
