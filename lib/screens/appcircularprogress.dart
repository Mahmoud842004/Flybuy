import 'package:flutter/material.dart';

class Appcircularprogress extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      backgroundColor: Theme.of(context).primaryColorLight,
      valueColor: AlwaysStoppedAnimation<Color>(
        (Theme.of(context).primaryColor),
      ),
    );
  }
}
