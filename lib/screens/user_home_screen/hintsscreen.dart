import 'package:flutter/material.dart';
import 'package:fly_buy/models/hint.dart';

class Hintscreen extends StatefulWidget {
  const Hintscreen({@required this.size});
  final Size size;

  @override
  _HintscreenState createState() => _HintscreenState();
}

class _HintscreenState extends State<Hintscreen> {
  final PageController controller = PageController();

  final List<Hint> hintslist = const [
    Hint(
        hintorder: 1,
        hint:
            'You can slide the item that in the cartlist to make some acitons like add,minuse,delete'),
    Hint(
        hintorder: 2,
        hint:
            'Click on your order in the when it colors in darkgreen to track it that meen that the order is delevring now'),
    Hint(
        hintorder: 3,
        hint:
            'if you are a driver you have a abilty to recive orders or not by avalable switchbox in the drawer of the app'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PageView(
            controller: controller,
            children: hintslist.map((e) {
              return Center(
                child: SizedBox(
                  width: widget.size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'Hint ${e.hintorder.toString()}',
                        style: TextStyle(color: Theme.of(context).primaryColor),
                      ),
                      SizedBox(
                        width: widget.size.width * 0.7,
                        child: Text(
                          e.hint,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: hintslist.map((e) {
              return Container(
                margin: EdgeInsets.only(right: widget.size.width * 0.05),
                child: CircleAvatar(
                  radius: 5,
                  backgroundColor: controller.page == e.hintorder - 1
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
