import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/hometext.dart';
import 'package:fly_buy/screens/user_home_screen/myappbar/myappbar.dart';
import 'package:fly_buy/screens/user_home_screen/productbox/productboxexport.dart';
import 'package:fly_buy/screens/user_home_screen/productscreen/productscreenexport.dart';

class Productscreen extends StatefulWidget {
  final Size size;
  final Products product;
  final Users userdata;
  final List productslist;
  final String imageurl;
  final bool isvertical;
  const Productscreen({
    @required this.size,
    @required this.product,
    @required this.userdata,
    @required this.productslist,
    @required this.imageurl,
    @required this.isvertical,
  });

  @override
  _ProductscreenState createState() => _ProductscreenState();
}

class _ProductscreenState extends State<Productscreen> {
  List quantityitems = [1, 2, 3, 4, 5, 6, 7, 8, 9];
  int count = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Productactionbutton(
        product: widget.product,
        count: count,
        userid: widget.userdata.id,
        size: widget.size,
      ),
      appBar: Myappbar(
        size: widget.size,
        title: widget.product.name,
        userdata: widget.userdata,
        productsdata: widget.productslist,
      ),
      body: SizedBox(
        width: widget.size.width,
        height: widget.size.height,
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Productimagecontanier(
                  size: widget.size,
                  product: widget.product,
                  imageurl: widget.imageurl,
                  isvertical: widget.isvertical,
                ),
                const Hometext(text: 'Price', islogin: false),
                SizedBox(height: widget.size.height * 0.01),
                Pricewidget.productscreen(
                    size: widget.size, product: widget.product),
                const Hometext(text: 'Rating', islogin: false),
                Ratingwidget.productscreen(
                    size: widget.size, product: widget.product),
                SizedBox(height: widget.size.height * 0.01),
                const Hometext(text: 'Quantity', islogin: false),
                SizedBox(height: widget.size.height * 0.01),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: widget.size.width * 0.07,
                    vertical: widget.size.height * 0.03,
                  ),
                  width: widget.size.width * 0.3,
                  height: widget.size.height * 0.05,
                  child: DropdownButton(
                    value: count,
                    items: quantityitems
                        .map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text(
                              e.toString(),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        count = value;
                      });
                    },
                  ),
                ),
                const Hometext(
                  text: 'Related Products',
                  islogin: false,
                ),
                Relatedproducts(
                  size: widget.size,
                  product: widget.product,
                  productlist: widget.productslist,
                  userdata: widget.userdata,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
