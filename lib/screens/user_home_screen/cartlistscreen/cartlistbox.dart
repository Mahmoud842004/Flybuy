import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/productbox/productbox.dart';

class Cartlistbox extends StatefulWidget {
 const Cartlistbox({
    @required this.size,
    @required this.product,
    @required this.userdata,
    @required this.hasgesture,
     this.productsdata,
  });
  final Size size;
  final Products product;
  final Users userdata;
  final bool hasgesture;
  final List productsdata;
  @override
  _CartlistboxState createState() => _CartlistboxState();
}

class _CartlistboxState extends State<Cartlistbox> {
  @override
  Widget build(BuildContext context) {
    return 
     Stack(
        children: [
          Productbox(
            product: widget.product,
            size: widget.size,
            userdata: widget.userdata,
            hasgesture:widget.hasgesture,
            productlist: widget.productsdata,
          ),
          Positioned(
            bottom: widget.size.height * 0.18,
            left: widget.size.width * 0.82,
            child: CircleAvatar(
              backgroundColor: Theme.of(context).accentColor,
              radius: 20,
              child: Text(
                widget.product.count.toString(),
                style: TextStyle(
                  color: Theme.of(context).primaryColorLight,
                ),
              ),
            ),
          ),
        ],
    );
  }
}
