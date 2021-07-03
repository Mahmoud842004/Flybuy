import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/orderscreen/orderbox.dart';

class Ordersscreen extends StatelessWidget {
  const Ordersscreen(
      {@required this.size,
      @required this.userdata,
      @required this.productsdata});
  final Size size;
  final Users userdata;
  final List productsdata;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Theme.of(context).primaryColorLight),
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(
          'Orders',
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
          ),
        ),
      ),
      body: userdata.orderlist == null || userdata.orderlist.length == 0
          ? Center(
              child: Text(
                'There is no Orders',
                style: TextStyle(
                  color: Colors.black,
                ),
              ),
            )
          : ListView.separated(
              padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.08, vertical: size.height * 0.05),
              itemCount: userdata.orderlist.length,
              itemBuilder: (context, index) {
                return Orderbox(
                  size: size,
                  orderid: userdata.orderlist[index],
                  userdata: userdata,
                  productsdata: productsdata,
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: size.height * 0.05);
              },
            ),
    );
  }
}
