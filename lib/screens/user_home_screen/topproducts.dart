import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';

import 'productbox/productbox.dart';

class Topproducts extends StatefulWidget {
  final Size size;
  final List<Products> productlist;
  final Users userdata;
  const Topproducts(
      {@required this.size,
      @required this.productlist,
      @required this.userdata});

  @override
  _TopproductsState createState() => _TopproductsState();
}

class _TopproductsState extends State<Topproducts> {
  List toplist;
  List<Products> gettoplist(List productlist) {
    List<Products> toplist = [];
    for (var i = 0; i < productlist.length; i++) {
      if (productlist[i].getrating() >= 4.9) {
        toplist.add(productlist[i]);
      }
    }
    return toplist;
  }

  @override
  void initState() {
    super.initState();
    toplist = gettoplist(widget.productlist);
    toplist.removeRange(9, toplist.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.size.width,
      child: Column(
        children: toplist.map((product) {
          return Productbox(
            product: product,
            size: widget.size,
            productlist: widget.productlist,
            userdata: widget.userdata,
            hasgesture: true,
          );
        }).toList(),
      ),
    );
  }
}
