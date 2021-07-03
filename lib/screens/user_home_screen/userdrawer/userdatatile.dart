import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/services/services.dart';

class Userdatatile extends StatefulWidget {
 const Userdatatile({@required this.isdriver, @required this.userdata});
  final bool isdriver;
  final Users userdata;
  @override
  _UserdatatileState createState() => _UserdatatileState();
}

class _UserdatatileState extends State<Userdatatile> {
  String imageurl;
  Condition condition = Condition.waiting;
  @override
  void initState() {
    if (widget.isdriver) {
      Storage().getdriverimage(widget.userdata.id).then((value) {
        if (mounted) {
          setState(() {
            if (value.runtimeType != Errormodel) {
              setState(() {
                imageurl=value;
                condition = widget.isdriver && imageurl == null
                        ? Condition.waiting
                        : widget.isdriver && imageurl.runtimeType == String
                            ? Condition.done
                            : Condition.waiting;
              });
            }
          });
        }
      });
    }else{
      condition=Condition.none;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: condition==Condition.done
          ? CircleAvatar(
            radius: 25,
              backgroundImage: NetworkImage(imageurl),
            )
          : condition == Condition.waiting
              ? CircleAvatar(
                radius: 25,
                  backgroundColor: Colors.grey,
                )
              : SizedBox.shrink(),
      title: Text(
        'Hello ${widget.userdata.name}',
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontStyle: FontStyle.italic,
          fontSize: 20,
        ),
      ),
      subtitle: Text(
        widget.userdata.phone,
        style: TextStyle(
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}

enum Condition {
  done,
  waiting,
  none,
}
