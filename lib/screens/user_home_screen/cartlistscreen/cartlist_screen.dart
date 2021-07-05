import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/cartlistscreen/cartlistbox.dart';
import 'package:fly_buy/screens/user_home_screen/cartlistscreen/cartlistexport.dart';
import 'package:fly_buy/services/database.dart';


class Cartlistscreen extends StatefulWidget {
  final Size size;
  final Users userdata;
  final dynamic productdata;

  const Cartlistscreen({
    @required this.size,
    @required this.userdata,
    @required this.productdata,
  });

  @override
  _CartlistscreenState createState() => _CartlistscreenState();
}

class _CartlistscreenState extends State<Cartlistscreen> {
  StreamSubscription streamSubscription;
  List<Products> cartlist;
  String error;
  Size size;
  Users userdata;
  List productdata;

  @override
  void initState() {
    size = widget.size;
    userdata = widget.userdata;
    productdata = widget.productdata is String ? [] : widget.productdata;
    streamSubscription =
        Database(uid: userdata.id).cartliststream.listen((event) {
      setState(() {
        cartlist = event;
      });
    }, onError: (error) {
      setState(() {
        error = error;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    streamSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: cartlist == null || cartlist.isEmpty
          ? const SizedBox.shrink()
          : Cartlistnavigationbar(
              cartlist: cartlist,
              size: size,
            ),
      appBar:
          Cartlistappbar(size: size, cartlist: cartlist, userdata: userdata),
      body: cartlist == null
          ?Center(
                  child: CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation(Theme.of(context).primaryColor),
                  ),
                ):
           cartlist.length == 0
              ?Center(
              child: Text(
                'There is no Products',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ) 
              : TweenAnimationBuilder(
                  duration: Duration(milliseconds: 300),
                  tween: Tween(begin: size.height, end: size.height * 0.01),
                  builder: (context, tween, widget) {
                    return ListView.builder(
                      padding: EdgeInsets.only(top: tween),
                      itemCount: cartlist.length,
                      itemBuilder: (context, index) {
                        return Slidable(
                          actionPane: const SlidableDrawerActionPane(),
                          actions: [
                            IconSlideAction(
                              icon: Icons.delete,
                              caption: 'Delete',
                              color: Theme.of(context).primaryColor,
                              onTap: () async {
                                await Database().deleteproductincartlist(
                                    productid: cartlist[index].id,
                                    userid: userdata.id);
                              },
                            ),
                            IconSlideAction(
                              icon: Icons.add,
                              caption: 'Add',
                              color: Theme.of(context).accentColor,
                              onTap: () async {
                                await Database().increaseproductincartlist(
                                  userid: userdata.id,
                                  productid: cartlist[index].id,
                                  count: cartlist[index].count,
                                );
                              },
                            ),
                            IconSlideAction(
                              icon: Icons.minimize_outlined,
                              caption: 'minuse',
                              color: Theme.of(context).primaryColorLight,
                              onTap: () async {
                                await Database().decreaseproductincartlist(
                                  userid: userdata.id,
                                  productid: cartlist[index].id,
                                  count: cartlist[index].count,
                                );
                              },
                            ),
                          ],
                          child: Cartlistbox(
                            hasgesture: true,
                            size: size,
                            product: cartlist[index],
                            userdata: userdata,
                            productsdata: productdata,
                          ),
                        );
                      },
                    );
                  },
                )
    );
  }
}
