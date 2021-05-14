import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/models/orders.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';
import 'package:random_string/random_string.dart';

class Cartlistappbar extends StatefulWidget with PreferredSizeWidget {
  Cartlistappbar(
      {@required this.size, @required this.userdata, @required this.cartlist});
  final Size size;
  final List cartlist;
  final Users userdata;

  @override
  _CartlistappbarState createState() => _CartlistappbarState();

  @override
  Size get preferredSize => Size.fromHeight(size.height * 0.08);
}

class _CartlistappbarState extends State<Cartlistappbar> {
  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: IconThemeData(
        color: Theme.of(context).primaryColorLight,
      ),
      backgroundColor: Theme.of(context).primaryColor,
      title: Text(
        'Cart list',
        style: TextStyle(
          fontSize: 20,
          color: Theme.of(context).primaryColorLight,
        ),
      ),
      actions: [
        isloading
            ? JumpingDotsProgressIndicator(
                dotSpacing: 3,
                color: Theme.of(context).primaryColorLight,
                fontSize: 30,
                numberOfDots: 3,
                milliseconds: 150,
              )
            : IconButton(
                icon: Icon(Icons.shopping_bag_rounded,
                    color: Theme.of(context).primaryColorLight),
                onPressed: () async {
                  if (widget.cartlist.length != 0 || widget.cartlist != null) {
                    setState(() {
                      isloading = true;
                    });
                    int items = 0;
                    for (var item in widget.cartlist) {
                      items += item.count;
                    }
                    String randomstring = randomString(15);
                    String id = randomstring;
                    Timestamp timestamp = Timestamp.now();
                    Orders order = Orders(
                      id: id,
                      driverid: null,
                      username: widget.userdata.name,
                      userphonenumber: widget.userdata.phone,
                      timestamp: timestamp,
                      items: items,
                      isdelivering: false,
                      isdelivered: false,
                    );
                    var result = await Database().makeanorder1(
                      order: order,
                      cartlist: widget.cartlist,
                      userdata: widget.userdata,
                    );
                    if (result != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(result),
                        ),
                      );
                    } else {
                      var value = await Database().afterorder(
                        userdata: widget.userdata,
                        order: order,
                        cartlist: widget.cartlist,
                      );
                      if (value != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(value),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('The order has been added'),
                          ),
                        );
                      }
                    }

                    setState(() {
                      isloading = false;
                    });
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'There is no items to make an order',
                        ),
                      ),
                    );
                  }
                },
              ),
      ],
    );
  }
}
