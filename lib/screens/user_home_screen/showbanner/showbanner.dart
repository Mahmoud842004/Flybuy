import 'package:flutter/material.dart';
import 'package:fly_buy/screens/user_home_screen/showbanner/imagebannercontaneir.dart';

class Showbanner extends StatefulWidget {
  final Size size;
  Showbanner({@required this.size});

  @override
  _ShowbannerState createState() => _ShowbannerState();
}

class _ShowbannerState extends State<Showbanner> {
  PageController controller;
  int pagenumber;
  List pageviewdata = [
    'lib/assets/pageview1.jpg',
    'lib/assets/pageview2.jpg',
    'lib/assets/pageview3.jpg',
  ];
  List pageviewnumbers = [0, 1, 2];
  @override
  void initState() {
    controller = PageController(
      initialPage: 0,
    );
    pagenumber = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: widget.size.width,
          height: widget.size.height * 0.3,
          color: Colors.grey[400],
          child: PageView(
            onPageChanged: (value) {
              setState(() {
                pagenumber = value;
              });
            },
            controller: controller,
            children: pageviewdata.map((e) {
              return Imagebanner(imagename: e);
            }).toList(),
          ),
        ),
        Positioned(
          bottom: widget.size.height * 0.02,
          top: widget.size.height * 0.2,
          right: widget.size.width * 0.3,
          left: widget.size.width * 0.3,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: pageviewnumbers.map((e) {
              return Container(
                width: widget.size.width * 0.1,
                height: widget.size.height * 0.015,
                decoration: BoxDecoration(
                  color: e == pagenumber ? Colors.white : Colors.grey,
                  shape: BoxShape.circle,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
