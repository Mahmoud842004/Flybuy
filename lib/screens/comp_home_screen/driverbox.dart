import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/services/services.dart';
import 'allorderscreen.dart';

class Driverbox extends StatefulWidget {
  Driverbox({@required this.size, @required this.driver, this.onmap = false});
  final Size size;
  final Users driver;
  final bool onmap;

  @override
  _DriverboxState createState() => _DriverboxState();
}

class _DriverboxState extends State<Driverbox> {
  String imageurl;

  @override
  void initState() {
    super.initState();
    Storage().getdriverimage(widget.driver.id).then((value) {
      if (mounted) {
        setState(() {
          imageurl = value;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onmap == false) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Allorderscreen(size: widget.size, driver: widget.driver);
              },
            ),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: widget.size.width * 0.03,
            vertical: widget.size.height * 0.01),
        height: widget.size.height * 0.25,
        decoration: BoxDecoration(
          color: widget.onmap ? Theme.of(context).accentColor : Colors.white10,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey[350],
            width: 1,
          ),
        ),
        child: Column(
          children: [
            ListTile(
              horizontalTitleGap: widget.size.width * 0.05,
              title: Text(
                widget.driver.name,
                style: TextStyle(
                  color: widget.onmap
                      ? Theme.of(context).primaryColorLight
                      : Theme.of(context).primaryColor,
                ),
              ),
              leading: imageurl.runtimeType == String
                  ? CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(imageurl),
                    )
                  : CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.grey,
                    ),
            ),
            SizedBox(
              height: widget.size.height * 0.03,
            ),
            Text(
              'Phone number: ${widget.driver.phone}',
              style: TextStyle(
                color: widget.onmap
                    ? Theme.of(context).primaryColorLight
                    : Theme.of(context).primaryColor,
              ),
            ),
            SizedBox(
              height: widget.size.height * 0.05,
            ),
            Text(
              'Is avalable: ${widget.driver.isavalable}',
              style: TextStyle(
                color: widget.onmap
                    ? Theme.of(context).primaryColorLight
                    : Theme.of(context).primaryColor,
              ),
            )
          ],
        ),
      ),
    );
  }
}
