import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/screens/user_home_screen/productscreen/productscreen.dart';
import 'package:fly_buy/services/database.dart';
import 'package:progress_indicators/progress_indicators.dart';

class Searchscreen extends StatefulWidget {
  final Size size;
  final List<Products> productsdata;
  final Users userdata;
  Searchscreen({this.size, this.productsdata, this.userdata});

  @override
  _SearchscreenState createState() => _SearchscreenState();
}

class _SearchscreenState extends State<Searchscreen> {
  String search;
  List listofproducts;
  @override
  void initState() {
    if(widget.productsdata!=null){
      listofproducts=widget.productsdata;
    }else{
      Database().getproducts().then((value) {
        if(mounted){
          setState(() {
            listofproducts=widget.productsdata;
          });
        }
      });
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(
          color: Theme.of(context).primaryColor,
        ),
        elevation: 0,
        title: Container(
          width: widget.size.width * 0.8,
          height: widget.size.height * 0.08,
          child: TextField(
            onChanged: (value) {
              setState(() {
                search = value;
              });
            },
            decoration: InputDecoration(
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                color: Theme.of(context).primaryColor,
              ),),
              hintText: 'Search',
              hintStyle: TextStyle(
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: widget.size.width,
          height: widget.size.height,
          child: listofproducts==null?Center(child: JumpingDotsProgressIndicator(
             color: Theme.of(context).primaryColor,
             dotSpacing: 3,
             fontSize: 50,
             milliseconds: 400,
            numberOfDots: 4,
          ),):ListView.separated(
            itemBuilder: (context, index) {
              if (search != null) {
                if (widget.productsdata[index].name != null) {
                  if (widget.productsdata[index].name
                      .trim()
                      .startsWith(search.toLowerCase().trim())) {
                    return ListTile(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) {
                            return Productscreen(
                              size: widget.size,
                              product: widget.productsdata[index],
                              userdata: widget.userdata,
                              productslist: widget.productsdata,
                            );
                          },
                        ));
                      },
                      title: Text(
                        widget.productsdata[index].name,
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                } else {
                  return SizedBox.shrink();
                }
              } else {
                return SizedBox.shrink();
              }
            },
            separatorBuilder: (context, index) {
              if (search != null) {
                if (widget.productsdata[index].name != null) {
                  if (widget.productsdata[index].name
                      .trim()
                      .startsWith(search.toLowerCase().trim())) {
                    return Divider(
                      color: Theme.of(context).primaryColor,
                      height: widget.size.height * 0.02,
                      thickness: 0.5,
                      indent: widget.size.width * 0.05,
                      endIndent: widget.size.width * 0.05,
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                } else {
                  return SizedBox.shrink();
                }
              } else {
                return SizedBox.shrink();
              }
            },
            itemCount: widget.productsdata.length,
          ),
        ),
      ),
    );
  }
}