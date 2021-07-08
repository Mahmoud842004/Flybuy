import 'package:flutter/material.dart';
import 'package:fly_buy/models/users.dart';
import 'package:fly_buy/screens/driver_home_screen/driverappbar.dart';
import 'package:fly_buy/screens/user_home_screen/orderscreen/orderbox.dart';
import 'package:fly_buy/screens/user_home_screen/userdrawer/appdrawer.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Driverhomescreen extends StatefulWidget {
  final Size size;
  final Users userdata;
  const Driverhomescreen({@required this.size, @required this.userdata});

  @override
  _DriverhomescreenState createState() => _DriverhomescreenState();
}

class _DriverhomescreenState extends State<Driverhomescreen> {
  dynamic orderlist;

  @override
  void initState() {
    Database()
        .getdriverorders(ordersids: widget.userdata.orderlist)
        .then((value) {
      if (mounted) {
        setState(() {
          orderlist = value;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Appdrawer.driver(size: widget.size, userdata: widget.userdata),
      appBar: Driverappbar(
        size: widget.size,
        orderlist: orderlist,
        driver: widget.userdata,
      ),
      body: orderlist == null
          ? Center(
              child: JumpingDotsProgressIndicator(
                color: Theme.of(context).primaryColor,
                dotSpacing: 5,
                fontSize: 40,
                milliseconds: 400,
                numberOfDots: 4,
              ),
            )
          : orderlist.runtimeType == String
              ? Center(
                  child: Text(orderlist),
                )
              : orderlist.length == 0
                  ? const Center(
                      child: Text('There is no orders'),
                    )
                  : TweenAnimationBuilder(
                      duration: const Duration(milliseconds: 500),
                      tween: Tween(
                          begin: widget.size.height,
                          end: widget.size.height * 0.05),
                      builder: (context, tween, child) {
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                            horizontal: widget.size.width * 0.05,
                            vertical: tween,
                          ),
                          itemBuilder: (context, index) {
                            return Orderbox(
                              openmap: false,
                              size: widget.size,
                              theorder: orderlist[index],
                              orderid: orderlist[index].id,
                              userdata: widget.userdata,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(height: widget.size.height * 0.05);
                          },
                          itemCount: orderlist.length,
                        );
                      },
                    ),
    );
  }
}
