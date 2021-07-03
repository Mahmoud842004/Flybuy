import 'package:flutter/material.dart';
import 'package:fly_buy/models/products.dart';

class Cartlistnavigationbar extends StatelessWidget {
  final List<Products> cartlist;
  final Size size;
  const Cartlistnavigationbar({@required this.cartlist,@required this.size});

  String gettotalprice(List<Products> cartlist) {
    var totalprice = 0.0;
    for (final item in cartlist) {
      totalprice += item.getprice()*item.count;
    }
    return totalprice.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size.width*0.1),
      height: size.height*0.08,
      color: Theme.of(context).primaryColorLight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Cash',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontSize: 25,
            ),
          ),
          Text(
            '${gettotalprice(cartlist)}  U.S.D',
          ),
        ],
      ),
    );
  }
}
