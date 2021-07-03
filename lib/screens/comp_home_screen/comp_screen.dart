import 'package:flutter/material.dart';
import 'package:fly_buy/services/auth.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';

import 'comp_screen_export.dart';

class Comphomescreen extends StatefulWidget {
  final Size size;
 const Comphomescreen({@required this.size});

  @override
  _ComphomescreenState createState() => _ComphomescreenState();
}

class _ComphomescreenState extends State<Comphomescreen> {
  dynamic driverslist;

  @override
  void initState() {
    Database().getavalabledrivers().then((value) {
      if (mounted) {
        setState(() {
          driverslist = value;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: GestureDetector(
          onDoubleTap: () async {
            await Auth().signout();
          },
          child: Text(
            'Fly buy comp',
            style: TextStyle(
              color: Theme.of(context).primaryColorLight,
            ),
          ),
        ),
      ),
      body: driverslist == null
          ? Center(
              child: JumpingDotsProgressIndicator(
                color: Theme.of(context).primaryColor,
                dotSpacing: 3,
                fontSize: 40,
                numberOfDots: 4,
              ),
            )
          : driverslist.length == 0
              ? Center(
                  child: Text(
                    'There is no avalable drivers',
                    style: TextStyle(color: Theme.of(context).primaryColor),
                  ),
                )
              : driverslist.runtimeType == String
                  ? Center(
                      child: Text(
                        driverslist,
                        style: TextStyle(color: Theme.of(context).primaryColor),
                      ),
                    )
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(
                          horizontal: widget.size.width * 0.1,
                          vertical: widget.size.height * 0.06),
                      itemBuilder: (context, index) {
                        return Driverbox(
                          size: widget.size,
                          driver: driverslist[index],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: widget.size.height * 0.5);
                      },
                      itemCount: driverslist.length,
                    ),
    );
  }
}
