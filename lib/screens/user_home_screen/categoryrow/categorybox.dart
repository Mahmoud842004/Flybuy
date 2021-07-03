import 'package:flutter/material.dart';
import 'package:fly_buy/models/category.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/categoryscreen.dart';

class Categorybox extends StatefulWidget {
  const Categorybox({
    Key key,
    @required this.size,
    @required this.productsdata,
    @required this.userdata,
    @required this.category
  }) : super(key: key);

  final Size size;
  final List productsdata;
  final Users userdata;
  final Categories category;

  @override
  _CategoryboxState createState() => _CategoryboxState();
}

class _CategoryboxState extends State<Categorybox> {

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return Categoryscreen(
                size: widget.size,
                productdata: widget.productsdata,
                category:widget.category,
                userdata:widget.userdata,
              );
            },
          ),
        );
      },
      child: Container(
        width: widget.size.width * 0.35,
        height: widget.size.height * 0.1,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(horizontal: widget.size.width * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(widget.category.image),
          ),
        ),
        child: Text(
          widget.category.name,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
