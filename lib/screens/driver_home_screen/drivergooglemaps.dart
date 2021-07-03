import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/orderscreen/orderbox.dart';
import 'package:fly_buy/services/database.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class Drivergooglemap extends StatefulWidget {
 const Drivergooglemap(
      {@required this.size, @required this.orderslist, @required this.driver});

  final Size size;
  final List orderslist;
  final Users driver;

  @override
  _DrivergooglemapState createState() => _DrivergooglemapState();
}

class _DrivergooglemapState extends State<Drivergooglemap> {
  StreamSubscription locationstream;
  GoogleMapController mapController;
  String error;
  Orders selectedorder;
  List ordermarkerslist;
  List orderslist;
  BitmapDescriptor drivericon;

  List getmarkerslist() {
   final List<dynamic> markerslist = [widget.driver.location];
    for (final Orders order in orderslist) {
      markerslist.add(order.location);
    }

    return markerslist;
  }

  Future<void> setdrivericon() async {
    final icon = await BitmapDescriptor.fromAssetImage(
       const ImageConfiguration(), 'lib/assets/drivericon.jpg');
    if (mounted) {
      setState(() {
        drivericon = icon;
      });
    }
  }

  Orders getorder(LatLng location) {
    Orders order;
    for (final Orders item in widget.orderslist) {
      if (item.location == location) {
        order = item;
        break;
      }
    }
    return order;
  }

  @override
  void initState() {
    setdrivericon();
    orderslist = widget.orderslist;
    locationstream = Location().onLocationChanged.listen((event) {
      if (mounted) {
        mapController.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(event.latitude, event.longitude),
              zoom: 18,
            ),
          ),
        );
        setState(() {
          widget.driver.location = LatLng(event.latitude, event.longitude);
          ordermarkerslist=getmarkerslist();
        });
        Database()
            .updatedriverlocation(
                LatLng(event.latitude, event.longitude), widget.driver.id)
            .then((value) {
          if (value != null) {
            if (mounted) {
              setState(() {
                error = value;
              });
            }
          }
        });
      }
    });
    ordermarkerslist = getmarkerslist();
    super.initState();
  }

  @override
  void dispose() {
    locationstream.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(
          'Orders location',
          style: TextStyle(
            color: Theme.of(context).primaryColorLight,
          ),
        ),
        actions: [
          if (selectedorder == null)const SizedBox.shrink() else IconButton(
                  icon:const Icon(Icons.done),
                  onPressed: () async {
                    final result = await Database()
                        .makeorderdelevered(selectedorder.id, widget.driver);
                    if (result != null) {
                      setState(() {
                        error = result;
                      });
                    } else {
                     final List newlist = widget.orderslist;
                      newlist.remove(selectedorder);
                      setState(() {
                        orderslist = newlist;
                        ordermarkerslist = getmarkerslist();
                        selectedorder = null;
                      });
                    }
                  },
                ),
        ],
      ),
      body: Builder(
        builder: (context) {
          return Stack(
            children: [
              GoogleMap(
                onTap: (LatLng position) {
                  setState(() {
                    selectedorder = null;
                    ordermarkerslist = getmarkerslist();
                  });
                },
                markers: ordermarkerslist.map((e) {
                  if (e == widget.driver.location) {
                    return Marker(
                      markerId: MarkerId(e.latitude.toString()),
                      position: e,
                      icon: drivericon,
                    );
                  } else {
                    return Marker(
                      onTap: () async {
                       final Orders order = getorder(e);
                        final result =
                            await Database().maketheorderdelevring(order.id);
                        if (result != null) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: result));
                        } else {
                          setState(() {
                            ordermarkerslist = [
                              widget.driver.location,
                              e,
                            ];
                            selectedorder = order;
                          });
                        }
                      },
                      markerId: MarkerId(e.latitude.toString()),
                      position: e,
                    );
                  }
                }).toSet(),
                initialCameraPosition: CameraPosition(
                  target: widget.driver.location,
                  zoom: 18,
                ),
                onMapCreated: (controller) {
                  setState(() {
                    mapController = controller;
                  });
                },
              ),
              if (selectedorder == null)const SizedBox.shrink() else Positioned(
                      bottom: widget.size.height * 0.03,
                      height: widget.size.height * 0.25,
                      left: widget.size.width * 0.1,
                      right: widget.size.width * 0.1,
                      child: Orderbox(
                        size: widget.size,
                        orderid: selectedorder.id,
                        userdata: widget.driver,
                        openmap: false,
                      ),
                    ),
              Positioned(
                top: widget.size.height * 0.03,
                child: error == null
                    ?const SizedBox.shrink()
                    : Text(
                        error,
                        style:const TextStyle(
                          color: Colors.red,
                        ),
                      ),
              )
            ],
          );
        },
      ),
    );
  }
}
