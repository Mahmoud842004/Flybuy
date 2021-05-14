import 'package:flutter/material.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/services/database.dart';

class Myalertdialog extends StatelessWidget {
  final String title;
  final Users userdata;
  final Size size;
  final TextEditingController controller = TextEditingController();
  Myalertdialog(
      {@required this.title, @required this.userdata, @required this.size});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Container(
        height: size.height * 0.15,
        width: size.width * 0.5,
        child: Center(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: title == 'Change name' ? 'New name' : 'New number',
              hintStyle: TextStyle(
                fontSize: 15,
                color: Theme.of(context).primaryColor,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                    color: Theme.of(context).primaryColor, width: 1.0),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Theme.of(context).primaryColor,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Theme.of(context).primaryColor,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            Navigator.pop(context);
            dynamic result;
            if (controller.text.length < 1 && title == 'Change name') {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('You must put a Name'),
                ),
              );
            } else {
              if (controller.text.length < 11 && title == 'Chagne number') {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('The phone number mustnot less than 11 number'),
                  ),
                );
              } else {
                if (title == 'Change name') {
                  result = await Database(uid: userdata.id).updateuserdata(
                      updatedata: 'name', newupdate: controller.text);
                } else {
                  result = await Database(uid: userdata.id).updateuserdata(
                      updatedata: 'phone', newupdate: controller.text);
                }
              }
            }

            if (result != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(result),
                ),
              );
            }
          },
          child: Text(
            'Save',
            style: TextStyle(color: Theme.of(context).primaryColor),
          ),
        ),
      ],
    );
  }
}
