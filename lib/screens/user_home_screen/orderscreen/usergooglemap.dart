import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/models/orders.dart';
import 'package:fly_buy/screens/comp_home_screen/comp_screen_export.dart';
import 'package:fly_buy/services/database.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Usergooglemap extends StatefulWidget {
  Usergooglemap({@required this.order, @required this.size});
  final Orders order;
  final Size size;

  @override
  _UsergooglemapState createState() => _UsergooglemapState();
}

class _UsergooglemapState extends State<Usergooglemap> {
  GoogleMapController controller;
  StreamSubscription streamcontroller;
  BitmapDescriptor drivericon;
  Users driver;

  void setdrivericon() async {
    var icon = await BitmapDescriptor.fromAssetImage(
        ImageConfiguration(), 'lib/assets/drivericon.jpg');
    if (mounted) {
      setState(() {
        drivericon = icon;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    setdrivericon();
    streamcontroller =
        Database(uid: widget.order.driverid).userstream.listen((event) {
      if (mounted) {
        controller.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(event.location.latitude, event.location.longitude),
              zoom: 18,
            ),
          ),
        );
        setState(() {
          driver = event;
        });
      }
    });
  }

  @override
  void dispose() {
    streamcontroller.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: IconThemeData(
          color: Theme.of(context).primaryColorLight,
        ),
        title: Text(
          'Track the order',
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
          ),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (anothercontroller) {
              setState(() {
                controller = anothercontroller;
              });
            },
            initialCameraPosition: CameraPosition(
              target: widget.order.location,
              zoom: 18,
            ),
            markers: [
              Marker(
                markerId: MarkerId('order location'),
                position: widget.order.location,
                icon: BitmapDescriptor.defaultMarker,
              ),
              driver != null
                  ? Marker(
                      markerId: MarkerId('driver location'),
                      position: driver.location,
                      icon: drivericon,
                    )
                  : Marker(
                      markerId: MarkerId('driver location'),
                      position: LatLng(0, 0),
                      icon: drivericon,
                    ),
            ].toSet(),
          ),
          driver != null
              ? Positioned(
                  bottom: widget.size.height * 0.03,
                  left: widget.size.width * 0.1,
                  right: widget.size.width * 0.1,
                  child:
                      Driverbox(size: widget.size, driver: driver, onmap: true),
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }
}
