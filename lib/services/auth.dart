import 'dart:async';
import 'package:connectivity/connectivity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fly_buy/services/database.dart';
import 'package:fly_buy/services/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:fly_buy/models/models.dart';
import 'dart:io';

class Auth {
  FirebaseAuth auth = FirebaseAuth.instance;
  GoogleSignIn googleSignIn = GoogleSignIn();

  // function to sign in
  Future signin({String email, String password}) async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      var result = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User user = result.user;
      return user;
    } catch (e) {
      print(e.message);
      return e.message;
    }
  }

  // function to sign in with google
  Future signinwithgoogle() async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      GoogleSignInAccount googleSignInAccount = await googleSignIn.signIn();
      GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;
      AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );
      var result = await auth.signInWithCredential(credential);
      User user = result.user;
      await Database().adduser(
        user: Users(
          name: user.displayName,
          phone: user.phoneNumber,
          isdriver: false,
          isavalable: false,
          iscomp: false,
          orderlist: [],
        ),
        uid: user.uid,
      );
      return user;
    } catch (e) {
      return e.message;
    }
  }

  // function to make a new user

  Future newuser(String email, String password, Users users, File file) async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      var result = await auth.createUserWithEmailAndPassword(
          email: email, password: password);
      User user = result.user;
      await Database().adduser(user: users, uid: user.uid);
      if (users.isdriver) {
        await Storage().putdriverimage(user.uid, file);
      }
    } catch (e) {
      return e.message;
    }
  }

  // function to sign out with google

  Future signout() async {
    try {
      var connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      return await auth.signOut();
    } catch (e) {
      return e.message;
    }
  }

  // stream for any auth changes
  Stream<User> get onauthchange {
    return auth.userChanges().map(
      (user) {
        if (user == null) {
          return null;
        } else {
          return user;
        }
      },
    );
  }
}


