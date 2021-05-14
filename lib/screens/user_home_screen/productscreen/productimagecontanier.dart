import 'package:flutter/material.dart';
import 'package:fly_buy/models/errormodel.dart';
import 'package:fly_buy/models/products.dart';
import 'package:fly_buy/services/services.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Productimagecontanier extends StatefulWidget {
  final Size size;
  final dynamic imageurl;
  final Products product;
  Productimagecontanier(
      {@required this.size, @required this.imageurl, this.product});

  @override
  _ProductimagecontanierState createState() => _ProductimagecontanierState();
}

class _ProductimagecontanierState extends State<Productimagecontanier> {
  dynamic imageurl;

  @override
  void initState() {
    imageurl = widget.imageurl;
    if (imageurl == null) {
      Storage().getproductimage(widget.product.id).then((value) {
         if(mounted){
           setState(() {
             imageurl = value;
           });
         }
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.size.width,
      height: widget.size.height * 0.3,
      alignment: Alignment.center,
      child: imageurl == null
          ? JumpingDotsProgressIndicator(
              color: Theme.of(context).primaryColor,
              dotSpacing: 5,
              fontSize: 50,
              milliseconds: 400,
              numberOfDots: 3,
            )
          : imageurl.runtimeType == Errormodel
              ? Text(imageurl.message)
              : Hero(
                  tag: widget.imageurl,
                  child: Image.network(
                    widget.imageurl,
                    fit: BoxFit.fill,
                    width: widget.size.width,
                    height: widget.size.height * 0.3,
                  ),
                ),
    );
  }
}
