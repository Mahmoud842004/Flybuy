import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Orders {
  final String id;
  final String driverid;
  final String username;
  final String userphonenumber;
  final LatLng location;
  final bool isdelivering;
  final bool isdelivered;
  final int items;
  final Timestamp timestamp;

  Orders({
    @required this.id,
    @required this.driverid,
    @required this.username,
    @required this.userphonenumber,
    this.location,
    @required this.isdelivering,
    @required this.isdelivered,
    @required this.timestamp,
    @required this.items,
  });

}
