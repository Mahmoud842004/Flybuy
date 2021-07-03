import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/cartlistscreen/cartlistexport.dart';
import 'package:fly_buy/screens/user_home_screen/searchscreen.dart';

List<Widget> actions({
  bool ishome,
  Size size,
  Users userdata,
  BuildContext context,
  dynamic productsdata,
}) {
  return ishome
      ? [
          IconButton(
            icon: Icon(
              Icons.search,
              color: Theme.of(context).primaryColorLight,
            ),
            onPressed: () async {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return Searchscreen(
                      size: size,
                      userdata: userdata,
                      productsdata:productsdata,
                    );
                  },
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(
              Icons.shopping_cart,
              color: Theme.of(context).primaryColorLight,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return Cartlistscreen(
                      size: size,
                      userdata: userdata,
                      productdata:productsdata
                    );
                  },
                ),
              );
            },
          ),
        ]
      
          : [
              IconButton(
                icon: Icon(
                  Icons.shopping_cart,
                  color: Theme.of(context).primaryColorLight,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Cartlistscreen(
                          size: size,
                          userdata: userdata,
                          productdata: productsdata,
                        );
                      },
                    ),
                  );
                },
              ),
            ];
}
