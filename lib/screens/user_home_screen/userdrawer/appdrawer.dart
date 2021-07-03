import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fly_buy/main.dart';
import 'package:fly_buy/models/users.dart';
import 'package:fly_buy/screens/user_home_screen/cartlistscreen/cartlistexport.dart';
import 'package:fly_buy/screens/user_home_screen/orderscreen/ordersscreen.dart';
import 'package:fly_buy/screens/user_home_screen/userdrawer/myalertdialog.dart';
import 'package:fly_buy/screens/user_home_screen/userdrawer/userdatatile.dart';
import 'package:fly_buy/screens/wholescreen.dart';
import 'package:fly_buy/services/auth.dart';
import 'package:fly_buy/services/services.dart';
import 'package:image_picker/image_picker.dart';

import 'drawerlisttile.dart';

class Appdrawer extends StatefulWidget {
  const Appdrawer({
    @required this.size,
    @required this.userdata,
    @required this.productdata,
    this.isdriver = false,
  });
  const Appdrawer.driver(
      {@required this.size,
      @required this.userdata,
      this.isdriver = true,
      this.productdata});
  final Size size;
  final Users userdata;
  final bool isdriver;
  final dynamic productdata;

  @override
  _AppdrawerState createState() => _AppdrawerState();
}

class _AppdrawerState extends State<Appdrawer> {
  void listtileontap(String tilename, BuildContext context) {
    switch (tilename) {
      case 'Cartlist':
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Cartlistscreen(
              size: widget.size,
              userdata: widget.userdata,
              productdata: widget.productdata);
        }));
        break;

      case 'Orders':
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Ordersscreen(
              size: widget.size,
              userdata: widget.userdata,
              productsdata: widget.productdata);
        }));
        break;

      case 'Change name':
        showDialog(
            context: context,
            builder: (context) {
              return Myalertdialog(
                  title: 'Change name',
                  userdata: widget.userdata,
                  size: widget.size);
            });
        break;
      case 'Change number':
        showDialog(
            context: context,
            builder: (context) {
              return Myalertdialog(
                  title: 'Change number',
                  userdata: widget.userdata,
                  size: widget.size);
            });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final drawerlisttile = widget.isdriver
        ? Drawerlisttileclass().driverlisttile(context)
        : Drawerlisttileclass().userdrawerlistile(context);

    return Drawer(
      child: Container(
        padding: EdgeInsets.only(top: widget.size.height * 0.05),
        child: Column(
          children: [
            Userdatatile(
              isdriver: widget.isdriver,
              userdata: widget.userdata,
            ),
            SizedBox(height: widget.size.height * 0.05),
            Container(
              height: widget.isdriver
                  ? widget.size.height * 0.18
                  : widget.size.height * 0.4,
              alignment: Alignment.topCenter,
              child: Column(
                children: drawerlisttile
                    .map(
                      (e) => Container(
                        margin:
                            EdgeInsets.only(bottom: widget.size.height * 0.009),
                        child: ListTile(
                          minLeadingWidth: widget.size.width * 0.1,
                          onTap: () {
                            listtileontap(e.name, context);
                          },
                          leading: e.icon,
                          title: Text(
                            e.name,
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            if (widget.isdriver) Container(
                    margin: EdgeInsets.only(bottom: widget.size.height * 0.009),
                    child: ListTile(
                      minLeadingWidth: widget.size.width * 0.1,
                      onTap: () async {
                        final newimage = await ImagePicker()
                            .getImage(source: ImageSource.gallery);
                        if (newimage.runtimeType != null) {
                          final image = File(newimage.path);
                          final result = await Storage()
                              .putdriverimage(widget.userdata.id, image);
                          if (result == null) {
                            Navigator.pushAndRemoveUntil(context,
                                MaterialPageRoute(
                              builder: (context) {
                                return const Wholescreen();
                              },
                            ), (route) => false);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  result.toString(),
                                ),
                              ),
                            );
                          }
                        }
                      },
                      leading: Icon(Icons.photo_camera,
                          color: Theme.of(context).primaryColor),
                      title: Text(
                        'Change image',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ) else const SizedBox.shrink(),
            if (widget.isdriver) SwitchListTile(
                    activeTrackColor: Theme.of(context).accentColor,
                    value: widget.userdata.isavalable,
                    onChanged: (newvalue) async {
                      final result = await Database().updateavalabilty(
                          newvalue: newvalue, userid: widget.userdata.id);
                      if (result.runtimeType == String) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: result,
                          ),
                        );
                      }
                    },
                    activeColor: Theme.of(context).accentColor,
                    title: Text(
                      'Avalable',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20.0),
                  ) else const SizedBox.shrink(),
            if (widget.isdriver) SizedBox(height: widget.size.height * 0.36) else SizedBox(height: widget.size.height * 0.3),
            ListTile(
              leading: Icon(Icons.input_outlined,
                  color: Theme.of(context).primaryColor),
              onTap: () async {
                final result = await Auth().signout();
                if (result.runtimeType == String) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(result)));
                } else {
                  Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                    builder: (context) {
                      return MyApp();
                    },
                  ), (route) => false);
                }
              },
              title: Text(
                'Sign out',
                style: TextStyle(
                  color: Colors.red[300],
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
