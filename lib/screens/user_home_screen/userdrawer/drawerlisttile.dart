import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/drawerlisttile.dart';

class Drawerlisttileclass {
  List userdrawerlistile(BuildContext context) {
    return [
      Drawerlisttile(
          name: 'Cartlist',
          icon:
              Icon(Icons.shopping_cart, color: Theme.of(context).primaryColor)),
      Drawerlisttile(
          name: 'Orders',
          icon: Icon(Icons.shopping_bag_rounded,
              color: Theme.of(context).primaryColor)),
      Drawerlisttile(
          name: 'Change name',
          icon:
              Icon(Icons.contact_page, color: Theme.of(context).primaryColor)),
      Drawerlisttile(
          name: 'Change number',
          icon: Icon(Icons.phone, color: Theme.of(context).primaryColor)),
    ];
  }

  List driverlisttile(BuildContext context) {
    return [
      Drawerlisttile(
          name: 'Change name',
          icon:
              Icon(Icons.contact_page, color: Theme.of(context).primaryColor)),
      Drawerlisttile(
          name: 'Change number',
          icon: Icon(Icons.phone, color: Theme.of(context).primaryColor)),
    ];
  }
}
