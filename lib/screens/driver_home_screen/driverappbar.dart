import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/driver_home_screen/drivergooglemaps.dart';

class Driverappbar extends StatelessWidget with PreferredSizeWidget {
  final Size size;
  final List orderlist;
  final Users driver;
  Driverappbar(
      {@required this.size, @required this.orderlist, @required this.driver});
  @override
  Size get preferredSize => Size.fromHeight(size.height * 0.08);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: [
        IconButton(
            icon: const Icon(Icons.map),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return Drivergooglemap(
                      driver: driver,
                      orderslist: orderlist,
                      size: size,
                    );
                  },
                ),
              );
            })
      ],
      iconTheme: IconThemeData(
        color: Theme.of(context).primaryColorLight,
      ),
      backgroundColor: Theme.of(context).primaryColor,
      title: Text(
        'Fly buy driver',
        style: TextStyle(
          color: Theme.of(context).primaryColorLight,
        ),
      ),
    );
  }
}
