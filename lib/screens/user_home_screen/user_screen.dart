import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/categoryrow/categoryrow.dart';
import 'package:fly_buy/screens/user_home_screen/myappbar/myappbar.dart';
import 'package:fly_buy/screens/user_home_screen/user_screen_export.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Userhomescreen extends StatefulWidget {
  final Size size;
  final Users userdata;
  final List productlist;
  const Userhomescreen({
    @required this.size,
    @required this.userdata,
    this.productlist,
  });

  @override
  _UserhomescreenState createState() => _UserhomescreenState();
}

class _UserhomescreenState extends State<Userhomescreen> {
  var productsdata;

  @override
  void initState() {
    super.initState();

    Database().getproducts().then((value) {
      if (mounted) {
        setState(() {
          productsdata = value;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Appdrawer(
        size: widget.size,
        userdata: widget.userdata,
        productdata: productsdata,
      ),
      appBar: Myappbar(
        size: widget.size,
        title: 'Fly buy',
        userdata: widget.userdata,
        productsdata: productsdata,
        ishome: true,
      ),
      body: SizedBox(
        width: widget.size.width,
        height: widget.size.height,
        child: ListView(
          children: [
            Column(
              children: [
                Showbanner(size: widget.size),
                productsdata == null
                    ? SizedBox(
                        width: widget.size.width,
                        height: widget.size.height * 0.5,
                        child: Center(
                          child: JumpingDotsProgressIndicator(
                            color: Theme.of(context).primaryColor,
                            dotSpacing: 7,
                            numberOfDots: 4,
                            fontSize: 50,
                            milliseconds: 400,
                          ),
                        ),
                      )
                    : productsdata is String
                        ? Container(
                            width: widget.size.width,
                            height: widget.size.height * 0.6,
                            alignment: Alignment.center,
                            child: Text(
                              productsdata.toString(),
                              style: TextStyle(
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              Categoryrow(
                                size: widget.size,
                                productsdata: productsdata,
                                userdata: widget.userdata,
                              ),
                              Seeall(
                                size: widget.size,
                                productlist: productsdata,
                                userdata: widget.userdata,
                              ),
                              Appdivider(size: widget.size),
                              Hometext(
                                text: 'Top Products',
                                islogin: false,
                              ),
                              Topproducts(
                                size: widget.size,
                                productlist: productsdata,
                                userdata: widget.userdata,
                              ),
                            ],
                          ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
