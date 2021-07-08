import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Users {
  final String id;
  final String name;
  final String phone;
  final bool isavalable;
  final bool isdriver;
  final bool iscomp;
  LatLng location;
  final List orderlist;

  Users({
    this.id,
    @required this.name,
    this.location,
    @required this.phone,
    @required this.isdriver,
    @required this.iscomp,
    @required this.isavalable,
    @required this.orderlist,
  });
}
