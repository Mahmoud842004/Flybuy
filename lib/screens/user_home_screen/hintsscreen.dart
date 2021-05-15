import 'package:flutter/material.dart';
import 'package:fly_buy/models/hint.dart';
import 'package:fly_buy/screens/login_screens/loginscreen.dart';

class Hintscreen extends StatefulWidget {
  Hintscreen({@required this.size});
  final Size size;

  @override
  _HintscreenState createState() => _HintscreenState();
}

class _HintscreenState extends State<Hintscreen> {
  List hintslist = [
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
  List selectedpoints = [1, 2, 3];
  Hint selectedhint;

  @override
  void initState() {
    super.initState();
    selectedhint = hintslist[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (selectedhint.hintorder == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Loginscreen(size: widget.size);
                },
              ),
            );
          } else {
            setState(() {
              selectedhint = hintslist[selectedhint.hintorder];
            });
          }
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: Icon(
          Icons.arrow_forward,
          color: Theme.of(context).primaryColorLight,
        ),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: widget.size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Hint ${selectedhint.hintorder.toString()}',
                style: TextStyle(color: Theme.of(context).primaryColor),
              ),
              Container(
                width: widget.size.width * 0.7,
                child: Text(
                  selectedhint.hint,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: selectedpoints.map((e) {
                  return Container(
                    margin: EdgeInsets.only(right: widget.size.width * 0.05),
                    child: CircleAvatar(
                      radius: 5,
                      backgroundColor: selectedhint.hintorder == e
                          ? Theme.of(context).primaryColor
                          : Colors.grey,
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
