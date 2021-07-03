import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/orderscreen/usergooglemap.dart';
import 'package:fly_buy/services/services.dart';
import 'package:progress_indicators/progress_indicators.dart';
import 'orderproductsscreen.dart';

class Orderbox extends StatefulWidget {
  final Size size;
  final String orderid;
  final Users userdata;
  final List productsdata;
  final dynamic theorder;
  final bool openmap;

  const Orderbox({
    @required this.size,
    @required this.orderid,
    @required this.userdata,
    this.openmap = true,
    this.productsdata,
    this.theorder,
  });
  @override
  _OrderboxState createState() => _OrderboxState();
}

class _OrderboxState extends State<Orderbox> {
  StreamSubscription streamSubscription;
  Orders order;

  String getday(int weakday) {
    final DateTime now = DateTime.now();
    if (weakday == now.weekday) {
      return 'Today';
    } else if (now.weekday - weakday == 1) {
      return 'Yesterday';
    } else {
      switch (weakday) {
        case 1:
          return 'Monday';
          break;
        case 2:
          return 'Tuesday';
          break;
        case 3:
          return 'Wednesday';
          break;
        case 4:
          return 'Thursday';
          break;
        case 5:
          return 'Friday';
          break;
        case 6:
          return 'Saturday';
          break;
        case 7:
          return 'Sunday';
          break;
      }
    }
    return '';
  }

  String getminutes(int minutes) {
    if (minutes.toString().length > 1) {
      return minutes.toString();
    } else {
      return '0$minutes';
    }
  }

  @override
  void initState() {
    if (widget.theorder == null) {
      streamSubscription =
          Database(uid: widget.orderid).orderstream.listen((event) {
        if (mounted) {
          setState(() {
            order = event;
          });
        }
      });
    } else {
      if (mounted) {
        setState(() {
          order = widget.theorder;
        });
      }
    }
    super.initState();
  }

  @override
  void dispose() {
    streamSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (order != null) {
      return GestureDetector(
        onTap: () {
          if (order.isdelivering == true && widget.openmap == true) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Usergooglemap(order: order, size: widget.size);
                },
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Orderproducts(
                    order: order,
                    size: widget.size,
                    userdata: widget.userdata,
                  );
                },
              ),
            );
          }
        },
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: widget.size.width * 0.08,
                vertical: widget.size.height * 0.04,
              ),
              height: widget.size.height * 0.25,
              decoration: BoxDecoration(
                color: order.isdelivering
                    ? Theme.of(context).accentColor
                    : Colors.white10,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.grey[350],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        getday(order.timestamp.toDate().weekday),
                        style: TextStyle(
                            color: order.isdelivering
                                ? Theme.of(context).primaryColorLight
                                : Theme.of(context).primaryColor),
                      ),
                      Text(
                        '${order.timestamp.toDate().day}/${order.timestamp.toDate().month}',
                        style: TextStyle(
                          color: order.isdelivering
                              ? Theme.of(context).primaryColorLight
                              : Theme.of(context).primaryColor,
                        ),
                      ),
                      Text(
                        '${order.timestamp.toDate().hour}:${getminutes(order.timestamp.toDate().minute)}',
                        style: TextStyle(
                            color: order.isdelivering
                                ? Theme.of(context).primaryColorLight
                                : Theme.of(context).primaryColor),
                      ),
                    ],
                  ),
                  SizedBox(height: widget.size.height * 0.025),
                  Text(
                    'Items: ${order.items}',
                    style: TextStyle(
                      color: order.isdelivering
                          ? Theme.of(context).primaryColorLight
                          : Theme.of(context).primaryColor,
                    ),
                  ),
                  SizedBox(height: widget.size.height * 0.025),
                  Text(
                    'Is delivering: ${order.isdelivering}',
                    style: TextStyle(
                      color: order.isdelivering
                          ? Theme.of(context).primaryColorLight
                          : Theme.of(context).primaryColor,
                    ),
                  ),
                  SizedBox(height: widget.size.height * 0.025),
                  Text(
                    'Is delivered: ${order.isdelivered}',
                    style: TextStyle(
                      color: order.isdelivering
                          ? Theme.of(context).primaryColorLight
                          : Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            if (order != null && order.isdelivered) Positioned(
                    bottom: widget.size.height * 0.03,
                    right: widget.size.width * 0.05,
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).accentColor,
                      radius: 15.0,
                      child: Icon(Icons.done,
                          color: Theme.of(context).primaryColorLight),
                    ),
                  ) else const SizedBox.shrink(),
          ],
        ),
      );
    } else {
      return JumpingDotsProgressIndicator(
        color: Theme.of(context).primaryColor,
        fontSize: 50,
        numberOfDots: 4,
        dotSpacing: 7,
        milliseconds: 300,
      );
    }
  }
}
