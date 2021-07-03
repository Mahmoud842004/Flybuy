import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/cartlistscreen/cartlistbox.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Orderproducts extends StatelessWidget {
 const Orderproducts(
      {@required this.order,
      @required this.userdata,
      @required this.size});
  final Orders order;
  final Users userdata;
  final Size size;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products',
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
          ),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: IconThemeData(
          color: Theme.of(context).primaryColorLight,
        ),
      ),
      body: FutureBuilder(
        future: Database().getproductsoforder(order.id),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemBuilder: (context, index) {
                return Cartlistbox(
                  size: size,
                  product: snapshot.data[index],
                  userdata: userdata,
                  hasgesture: false,
                );
              },
              itemCount: snapshot.data.length,
            );
          } else {
            return SizedBox(
              width: size.width,
              height: size.height,
              child: Center(
                child: JumpingDotsProgressIndicator(
                  color: Theme.of(context).primaryColor,
                  dotSpacing: 7,
                  fontSize: 50,
                  milliseconds: 400,
                  numberOfDots: 4,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
