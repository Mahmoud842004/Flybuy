import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/cupertino.dart';
import 'package:fly_buy/models/models.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class Database {
  CollectionReference products =
      FirebaseFirestore.instance.collection('products');

  CollectionReference users = FirebaseFirestore.instance.collection('users');

  CollectionReference orders = FirebaseFirestore.instance.collection('orders');

  String uid;

  Database({this.uid});

  // function to get all prodcuts data from the app server
  Future getproducts() async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'There is no Internet connection';
      } else {
        List<Products> listofproducts = [];
        Products product;
        QuerySnapshot data = await products.get();
        bool haserror = false;
        List datalist = [
          'name',
          'type',
          'ratingnumber',
          'rating',
          'price',
          'discount'
        ];
        for (var item in data.docs) {
          for (var dataitem in datalist) {
            if (item.data()[dataitem] == null) {
              haserror = true;
              break;
            } else {
              haserror = false;
            }
          }
          if (haserror == false) {
            product = Products(
              id: item.id,
              name: item.data()['name'],
              type: item.data()['type'],
              ratingnumber: item.data()['ratingnumber'].toInt(),
              rating: item.data()['rating'].toInt(),
              price: item.data()['price'].toInt(),
              discount: item.data()['discount'].toInt(),
            );
            listofproducts.add(product);
            product = Products();
          }
        }

        return listofproducts;
      }
    } catch (e) {
      return e.toString();
    }
  }

  // function to add new user

  Future adduser({Users user, String uid}) async {
    await users.doc(uid).set({
      'name': user.name,
      'phone': user.phone,
      'is driver': user.isdriver,
      'is comp': user.iscomp,
      'is avalable': user.isavalable,
      'orderlist': user.orderlist,
      'location': user.isdriver
          ? GeoPoint(user.location.latitude, user.location.longitude)
          : null,
    });
  }

  // function to get cartlist

  List<Products> getspcificproducts(QuerySnapshot querySnapshot) {
    List<Products> productlist = [];
    Products product;
    for (var item in querySnapshot.docs) {
      product = Products(
        id: item.id,
        name: item.data()['name'],
        type: item.data()['type'],
        price: item.data()['price'],
        ratingnumber: item.data()['ratingnumber'].toInt(),
        rating: item.data()['rating'].toInt(),
        discount: item.data()['discount'].toInt(),
        count: item.data()['count'].toInt(),
      );
      productlist.add(product);
    }
    return productlist;
  }

  // stream to listen to cartlist

  Stream<List<Products>> get cartliststream {
    return users
        .doc(uid)
        .collection('cartlist')
        .snapshots()
        .map((snapshot) => getspcificproducts(snapshot));
  }

  // stream to listen user data

  Stream<Users> get userstream {
    return users.doc(uid).snapshots().map(
          (event) => Users(
            id: uid,
            name: event.data()['name'],
            phone: event.data()['phone'],
            isdriver: event.data()['is driver'],
            iscomp: event.data()['is comp'],
            isavalable: event.data()['is avalable'],
            orderlist: event.data()['orderlist'],
            location: event.data()['location'] == null
                ? null
                : LatLng(event.data()['location'].latitude,
                    event.data()['location'].longitude),
          ),
        );
  }

  // function to add product to cartlist

  Future addtocartlist(Products product, String userid, int count) async {
    var conctivityresult = await Connectivity().checkConnectivity();
    if (conctivityresult == ConnectivityResult.none) {
      return 'There is no connection';
    } else {
      try {
        await users.doc(userid).collection('cartlist').doc(product.id).set({
          'id': product.id,
          'name': product.name,
          'type': product.type,
          'ratingnumber': product.ratingnumber,
          'rating': product.rating,
          'price': product.price,
          'discount': product.discount,
          'count': count,
        });
        return true;
      } catch (e) {
        return e.message;
      }
    }
  }

  // function to increase product in cartlist
  Future increaseproductincartlist(
      {String userid, String productid, int count}) async {
    try {
      await users.doc(userid).collection('cartlist').doc(productid).update({
        'count': count + 1,
      });
    } catch (e) {
      return e.toString();
    }
  }

// function to decrease product in cartlist

  Future decreaseproductincartlist(
      {String userid, String productid, int count}) async {
    try {
      if (count > 1) {
        await users.doc(userid).collection('cartlist').doc(productid).update({
          'count': count - 1,
        });
      } else {
        await users.doc(userid).collection('cartlist').doc(productid).delete();
      }
    } catch (e) {
      return e.toString();
    }
  }

// function to delete product in cartlist

  Future deleteproductincartlist({String userid, String productid}) async {
    try {
      await users.doc(userid).collection('cartlist').doc(productid).delete();
    } catch (e) {
      return e.toString();
    }
  }

  // funcition to update user name or number

  Future updateuserdata({String newupdate, String updatedata}) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      return 'There is no internet connection';
    }
    try {
      await users.doc(uid).update({updatedata: newupdate});
    } catch (e) {
      return e.message;
    }
  }

  List newcartlist(Users userdata, Orders order) {
    if (userdata.orderlist.length == 0) {
      print('gkegegkegne');
      return [order.id];
    } else {
      List newlist = userdata.orderlist;
      newlist.add(order.id);
      return newlist;
    }
  }

  // functoin to make an order

  Future makeanorder1({
    @required Orders order,
    @required List<Products> cartlist,
    @required Users userdata,
  }) async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'There is no internet connection';
      } else {
        if (cartlist.length == 0 || cartlist == null) {
          return 'There is no items to make an order';
        } else {
          var location = Location();
          var permision = await location.hasPermission();
          var serviceenable = await location.serviceEnabled();
          if (serviceenable) {
            switch (permision) {
              case PermissionStatus.denied:
                var newpermision = await location.requestPermission();
                if (newpermision == PermissionStatus.denied ||
                    newpermision == PermissionStatus.deniedForever) {
                  return 'You cannot make an order with out the locaiton';
                } else {
                  await makeanorder2(
                      location: location, order: order, cartlist: cartlist);
                }
                break;
              case PermissionStatus.granted:
                await makeanorder2(
                    location: location, order: order, cartlist: cartlist);
                break;
              case PermissionStatus.deniedForever:
                return 'You cannot make an order with out the locaiton';
                break;
              default:
            }
          } else {
            var newserviceenable = await location.requestService();
            if (newserviceenable) {
              switch (permision) {
                case PermissionStatus.denied:
                  var newpermision = await location.requestPermission();
                  if (newpermision == PermissionStatus.denied ||
                      newpermision == PermissionStatus.deniedForever) {
                    return 'You cannot make an order with out the locaiton';
                  } else {
                    await makeanorder2(
                        location: location, order: order, cartlist: cartlist);
                  }
                  break;
                case PermissionStatus.granted:
                  await makeanorder2(
                      location: location, order: order, cartlist: cartlist);
                  break;
                case PermissionStatus.deniedForever:
                  return 'You cannot make an order with out the locaiton';
                  break;
                default:
              }
            } else {
              return 'You cannot make an order with out the locaiton';
            }
          }
        }
      }
    } catch (e) {
      return e.toString();
    }
  }

  // function for the secound stage for making order
  Future makeanorder2({
    @required Location location,
    @required Orders order,
    @required List cartlist,
  }) async {
    var userlocation = await location.getLocation();
    GeoPoint geoPoint = GeoPoint(userlocation.latitude, userlocation.longitude);
    await orders.doc(order.id).set({
      'driverid': order.driverid,
      'username': order.username,
      'userphone': order.userphonenumber,
      'location': geoPoint,
      'timestamp': order.timestamp,
      'isdelivering': order.isdelivering,
      'items': order.items,
      'isdelivered': order.isdelivered,
    });
    for (var item in cartlist) {
      await orders.doc(order.id).collection('products').doc(item.id).set({
        'name': item.name,
        'type': item.type,
        'ratingnumber': item.ratingnumber,
        'rating': item.rating,
        'price': item.price,
        'discount': item.discount,
        'count': item.count,
      });
    }
  }

  // funciton to delete the cartlist of the user after order and put the new order in his data
  Future afterorder(
      {@required Users userdata,
      @required Orders order,
      @required List cartlist}) async {
    try {
      var newlist = newcartlist(userdata, order);
      await users.doc(userdata.id).update({'orderlist': newlist});

      for (var item in cartlist) {
        await users
            .doc(userdata.id)
            .collection('cartlist')
            .doc(item.id)
            .delete();
      }
    } catch (e) {
      return e.toString();
    }
  }

  // stream on user order

  Stream get orderstream {
    return orders.doc(uid).snapshots().map(
          (event) => Orders(
            id: event.id,
            location: LatLng(event.data()['location'].latitude,
                event.data()['location'].longitude),
            driverid: event.data()['driverid'],
            username: event.data()['username'],
            userphonenumber: event.data()['userphone'],
            isdelivering: event.data()['isdelivering'],
            isdelivered: event.data()['isdelivered'],
            items: event.data()['items'],
            timestamp: event.data()['timestamp'],
          ),
        );
  }

  Future getproductsoforder(String orderid) async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'There is no internet connection';
      } else {
        var products = await orders.doc(orderid).collection('products').get();
        return getspcificproducts(products);
      }
    } catch (e) {
      return e.toString();
    }
  }

  Future getdriverorders({@required List ordersids}) async {
    try {
      if (ordersids.length == 0) {
        return [];
      } else {
        List<Orders> orderlist = [];
        Orders order;
        for (var orderid in ordersids) {
          var orderdocument = await orders.doc(orderid).get();
          order = Orders(
            id: orderdocument.id,
            driverid: orderdocument.data()['driverid'],
            username: orderdocument.data()['username'],
            userphonenumber: orderdocument.data()['userphone'],
            isdelivering: orderdocument.data()['isdelivering'],
            isdelivered: orderdocument.data()['isdelivered'],
            timestamp: orderdocument.data()['timestamp'],
            items: orderdocument.data()['items'],
            location: LatLng(
              orderdocument.data()['location'].latitude,
              orderdocument.data()['location'].longitude,
            ),
          );
          orderlist.add(order);
        }
        return orderlist;
      }
    } catch (e) {
      return e.toString();
    }
  }

  Future updateavalabilty(
      {@required bool newvalue, @required String userid}) async {
    try {
      await users.doc(userid).update({
        'is avalable': newvalue,
      });
    } catch (e) {
      return e.toString();
    }
  }

  Future getavalabledrivers() async {
    try {
      List driverslist = [];
      var usercolleciton = await users.get();
      for (var user in usercolleciton.docs) {
        if (user.data()['is avalable']) {
          Users driver;
          driver = Users(
            id: user.id,
            name: user.data()['name'],
            phone: user.data()['phone'],
            isdriver: user.data()['is driver'],
            iscomp: user.data()['is comp'],
            isavalable: user.data()['is avalable'],
            orderlist: user.data()['orderlist'],
            location: LatLng(
              user.data()['location'].latitude,
              user.data()['location'].longitude,
            ),
          );
          driverslist.add(driver);
        }
      }
      return driverslist;
    } catch (e) {
      return e.toString();
    }
  }

  Future getorderstodeliver() async {
    try {
      List orderslist = [];
      var ordercollection = await orders.get();
      for (var orderdocument in ordercollection.docs) {
        if (orderdocument.data()['driverid'] == null) {
          Orders order;
          order = Orders(
            id: orderdocument.id,
            driverid: orderdocument.data()['driverid'],
            username: orderdocument.data()['username'],
            userphonenumber: orderdocument.data()['userphone'],
            isdelivering: orderdocument.data()['isdelivering'],
            isdelivered: orderdocument.data()['isdelivered'],
            timestamp: orderdocument.data()['timestamp'],
            items: orderdocument.data()['items'],
            location: LatLng(
              orderdocument.data()['location'].latitude,
              orderdocument.data()['location'].longitude,
            ),
          );
          orderslist.add(order);
        }
      }
      return orderslist;
    } catch (e) {
      return e.toString();
    }
  }

  List newdriverorderlist(List orderlist, String neworderid) {
    if (orderlist.length == 0) {
      return [neworderid];
    } else {
      var newlist = orderlist;
      newlist.add(neworderid);
      return newlist;
    }
  }

  Future addordertodriver({Users driver, String orderid}) async {
    try {
      await orders.doc(orderid).update({
        'driverid': driver.id,
      });
      await users.doc(driver.id).update({
        'orderlist': newdriverorderlist(driver.orderlist, orderid),
      });
    } catch (e) {
      return e.toString();
    }
  }

  Future updatedriverlocation(LatLng newlocation, String driverid) async {
    try {
      await users.doc(driverid).update({
        'location': GeoPoint(newlocation.latitude, newlocation.longitude),
      });
    } catch (e) {
      return e.toString();
    }
  }

  Future maketheorderdelevring(String orderid) async {
    try {
      await orders.doc(orderid).set({
        'isdelivering': true,
      }, SetOptions(merge: true));
      print('done');
    } catch (e) {
      return e.toString();
    }
  }

  List newafterdeleteorderlist(Users driver, String orderid) {
    List newlist = driver.orderlist;
    newlist.remove(orderid);
    return newlist;
  }

  Future makeorderdelevered(String orderid, Users driver) async {
    try {
      await orders.doc(orderid).set({
        'isdelivered': true,
        'isdelivering': false,
      }, SetOptions(merge: true));
      await users.doc(driver.id).set({
        'orderlist': newafterdeleteorderlist(driver, orderid),
      }, SetOptions(merge: true));
    } catch (e) {
      return e.toString();
    }
  }
}
