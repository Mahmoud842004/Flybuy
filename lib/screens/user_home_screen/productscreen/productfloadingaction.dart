import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/services/database.dart';

class Productactionbutton extends StatefulWidget {
  const Productactionbutton({
    @required this.product,
    @required this.count,
    @required this.userid,
    @required this.size,
  });

  final Products product;
  final int count;
  final String userid;
  final Size size;

  @override
  _ProductactionbuttonState createState() => _ProductactionbuttonState();
}

class _ProductactionbuttonState extends State<Productactionbutton> {
  bool isloading = false;
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: Theme.of(context).primaryColor,
      onPressed: () async {
        setState(() {
          isloading = true;
        });
        final result = await Database().addtocartlist(
          widget.product,
          widget.userid,
          widget.count,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.runtimeType == String ? result : 'The Item has been added',
            ),
          ),
        );
        setState(() {
          isloading = false;
        });
      },
      child: isloading
          ? SizedBox(
              width: widget.size.width * 0.057,
              height: widget.size.height * 0.029,
              child: CircularProgressIndicator(
                valueColor:
                    AlwaysStoppedAnimation(Theme.of(context).primaryColorLight),
              ),
            )
          : Icon(
              Icons.add_shopping_cart_rounded,
              color:Theme.of(context).primaryColorLight,
            ),
    );
  }
}
