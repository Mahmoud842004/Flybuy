import 'package:flutter/material.dart';
import 'package:fly_buy/main.dart';
import 'package:fly_buy/services/auth.dart';

class Signinwithgooglebotton extends StatelessWidget {
  final Size size;
  const Signinwithgooglebotton({@required this.size});

  @override
  Widget build(BuildContext context) {
    precacheImage(const AssetImage('lib/assets/google.jpg'), context);
    return GestureDetector(
      onTap: () async {
        final result = await Auth().signinwithgoogle();
        if (result.runtimeType == String) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result),
              duration: const Duration(milliseconds: 1500),
            ),
          );
        } else {
          Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) {
            return MyApp();
          }), (route) => false);
        }
      },
      child: Container(
        width: size.width * 0.7,
        height: size.height * 0.07,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Image.asset('lib/assets/google.jpg'),
            SizedBox(
              width: size.width * 0.08,
            ),
            Text(
              'Sign in with google',
              style: TextStyle(
                color: Colors.green[900],
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
