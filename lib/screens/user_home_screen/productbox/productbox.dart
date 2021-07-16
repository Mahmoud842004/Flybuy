import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/productbox/productboxexport.dart';
import 'package:fly_buy/screens/user_home_screen/productscreen/productscreen.dart';
import 'package:fly_buy/services/services.dart';

class Productbox extends StatefulWidget {
  final Size size;
  final Users userdata;
  final Products product;
  final List productlist;
  final bool isvertical;
  final bool hasgesture;
  const Productbox(
      {@required this.size,
      this.userdata,
      this.productlist,
      @required this.product,
      this.isvertical = false,
      @required this.hasgesture});

  const Productbox.vertical(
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
  Size size;
  Products product;
  String imageurl;
  bool isvertical;

  @override
  void initState() {
    super.initState();
    product = widget.product;
    size = widget.size;
    isvertical = widget.isvertical;
    Storage().getproductimage(product.id).then((value) {
      if (mounted) {
        setState(() {
          imageurl = value;
        });
      }
    });
  }

  List<Widget> returnlist() {
    return [
      imageurl == null
          ? Container(
              width: widget.isvertical ? size.width * 0.6 : size.width * 0.45,
              height: widget.size.height * 0.2,
              child: Icon(
                Icons.shopping_bag_rounded,
                size: 30.0,
                color: Theme.of(context).primaryColor,
              ),
            )
          : Hero(
              tag: product.name,
              child: ClipRRect(
                borderRadius: widget.isvertical
                    ? BorderRadius.zero
                    : BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        topLeft: Radius.circular(20),
                      ),
                child: Image.network(
                  imageurl,
                  errorBuilder: (context, widget, _) => Container(
                    height: size.height * 0.2,
                    width: isvertical ? size.width * 0.6 : size.width * 0.45,
                    color: Colors.grey,
                  ),
                  loadingBuilder: (context, widget, loadingprogress) {
                    if (loadingprogress == null) {
                      return widget;
                    }
                    return SizedBox(
                      height: size.height * 0.2,
                      width: isvertical ? size.width * 0.6 : size.width * 0.45,
                      child: Center(
                        child: Icon(
                          Icons.shopping_bag_rounded,
                          size: 30.0,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    );
                  },
                  filterQuality: FilterQuality.high,
                  cacheHeight: (widget.size.height * 0.2).toInt(),
                  cacheWidth: widget.isvertical
                      ? (size.width * 0.6).toInt()
                      : (size.width * 0.45).toInt(),
                  height: widget.size.height * 0.2,
                  width:
                      widget.isvertical ? size.width * 0.6 : size.width * 0.45,
                  fit: BoxFit.fill,
                ),
              ),
            ),
      Detailsbox(size: size, product: product),
    ];
  }

  @override
  Widget build(BuildContext context) {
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
                  isvertical: widget.isvertical,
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
          borderRadius: widget.isvertical
              ? BorderRadius.circular(10)
              : BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
          border: Border.all(
            color: Colors.grey[350],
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
                children: returnlist(),
              )
            : Row(
                children: returnlist(),
              ),
      ),
    );
  }
}
