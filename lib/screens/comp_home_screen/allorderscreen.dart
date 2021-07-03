import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/orderscreen/orderbox.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Allorderscreen extends StatefulWidget {
 const Allorderscreen({@required this.size, @required this.driver});
  final Size size;
  final Users driver;

  @override
  _AllorderscreenState createState() => _AllorderscreenState();
}

class _AllorderscreenState extends State<Allorderscreen> {
  dynamic orderslist;
  @override
  void initState() {
    Database().getorderstodeliver().then((value) {
      if (mounted) {
        setState(() {
          orderslist = value;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(
          'All orders',
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
          ),
        ),
      ),
      body: orderslist == null
          ? Center(
              child: JumpingDotsProgressIndicator(
                color: Theme.of(context).primaryColor,
                dotSpacing: 3,
                fontSize: 40,
                numberOfDots: 4,
                milliseconds: 400,
              ),
            )
          : orderslist.runtimeType == String
              ? Center(
                  child: Text(
                    orderslist.toString(),
                    style: TextStyle(color: Theme.of(context).primaryColor),
                  ),
                )
              : orderslist.length == 0
                  ? Center(
                      child: Text(
                        'There is no orders to deliver',
                        style: TextStyle(color: Theme.of(context).primaryColor),
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(
                          horizontal: widget.size.width * 0.08,
                          vertical: widget.size.height * 0.05),
                      itemBuilder: (context, index) {
                        return Dismissible(
                          key:const ValueKey(''),
                          onDismissed:(dismissdirection) async {
                            await Database().addordertodriver(
                              driver: widget.driver,
                              orderid: orderslist[index].id.toString(),
                            );
                          },
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: EdgeInsets.only(
                                right: widget.size.width * 0.05),
                            color: Colors.green,
                            child: Icon(Icons.add,
                                color: Theme.of(context).primaryColorLight),
                          ),
                          child: Orderbox(
                            size: widget.size,
                            theorder: orderslist[index],
                            orderid: orderslist[index].id.toString(),
                            userdata: widget.driver,
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: widget.size.height * 0.05);
                      },
                      itemCount: int.parse(orderslist.length.toString()),
                    ),
    );
  }
}
