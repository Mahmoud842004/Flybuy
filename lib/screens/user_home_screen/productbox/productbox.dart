import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/productscreen/productscreen.dart';
import 'package:fly_buy/services/services.dart';
import 'package:progress_indicators/progress_indicators.dart';
import 'productboxexport.dart';

class Productbox extends StatefulWidget {
  final Size size;
  final Users userdata;
  final Products product;
  final List productlist;
  final bool isvertical;
  final bool hasgesture;
  Productbox(
      {@required this.size,
      this.userdata,
      this.productlist,
      @required this.product,
      this.isvertical = false,
      @required this.hasgesture});

  Productbox.vertical(
      {@required this.size,
      this.userdata,
      this.productlist,
      @required this.product,
      this.isvertical = true,
      @required this.hasgesture});

  @override
  _ProductboxState createState() => _ProductboxState();
}

class _ProductboxState extends State<Productbox> {
  double paddinghorizontal = 0;
  double paddingvertical = 0;
  dynamic imageurl;
  Size size;
  Products product;

  @override
  void initState() {
    super.initState();

    size = widget.size;
    product = widget.product;
    Storage().getproductimage(product.id).then((value) {
      if (mounted) {
        setState(() {
          imageurl = value;
        });
      }
    });
  }

  Widget build(BuildContext context) {
    if (imageurl.runtimeType == String) {
      precacheImage(NetworkImage(imageurl), context);
    }
    return GestureDetector(
      onTap: () {
        if (widget.hasgesture) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Productscreen(
                  product: widget.product,
                  size: widget.size,
                  userdata: widget.userdata,
                  productslist: widget.productlist,
                  imageurl: imageurl,
                );
              },
            ),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: paddinghorizontal,
          vertical: paddingvertical,
        ),
        width: widget.isvertical
            ? widget.size.width * 0.6
            : widget.size.width * 0.9,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey[350],
            width: 1,
          ),
        ),
        margin: EdgeInsets.only(
          left: widget.size.width * 0.04,
          top: widget.size.height * 0.045,
          bottom: widget.size.height * 0.01,
          right: widget.size.width * 0.04,
        ),
        child: widget.isvertical
            ? Column(
                children: [
                  Container(
                    height: widget.size.height * 0.2,
                    width: size.width * 0.45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: imageurl.runtimeType == String
                        ? Hero(
                            tag: imageurl,
                            child: Image.network(
                              imageurl,
                              height: widget.size.height * 0.2,
                              width: size.width * 0.45,
                              fit: BoxFit.fill,
                              filterQuality: FilterQuality.low,
                            ),
                          )
                        : imageurl.runtimeType == Errormodel
                            ? Text(imageurl.message)
                            : JumpingDotsProgressIndicator(
                                color: Theme.of(context).primaryColor,
                                dotSpacing: 4,
                                fontSize: 40,
                                numberOfDots: 3,
                                milliseconds: 400,
                              ),
                  ),
                  Detailsbox(size: size, product: product),
                ],
              )
            : Row(
                children: [
                  Container(
                    height: size.height * 0.2,
                    width: size.width * 0.45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: imageurl.runtimeType == String
                        ? Hero(
                            tag: imageurl,
                            child: Image.network(
                              imageurl,
                              height: widget.size.height * 0.2,
                              width: size.width * 0.45,
                              fit: BoxFit.fill,
                              filterQuality: FilterQuality.low,
                            ),
                          )
                        : imageurl.runtimeType == Errormodel
                            ? Text(imageurl.message)
                            : JumpingDotsProgressIndicator(
                                color: Theme.of(context).primaryColor,
                                dotSpacing: 3,
                                fontSize: 20,
                                numberOfDots: 3,
                                milliseconds: 400,
                              ),
                  ),
                  Detailsbox(size: size, product: product),
                ],
              ),
      ),
    );
  }
}
