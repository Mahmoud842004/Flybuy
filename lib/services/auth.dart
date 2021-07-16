import 'dart:async';
import 'dart:io';

import 'package:connectivity/connectivity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:fly_buy/models/models.dart';
import 'package:fly_buy/services/database.dart';
import 'package:fly_buy/services/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Auth {
  FirebaseAuth auth = FirebaseAuth.instance;
  GoogleSignIn googleSignIn = GoogleSignIn();

  // function to sign in
  Future signin({String email, String password}) async {
    try {
      final connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      final result = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final User user = result.user;
      return user;
    } catch (e) {
      return e.message;
    }
  }

  // function to sign in with google
  Future signinwithgoogle() async {
    try {
      final connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      final GoogleSignInAccount googleSignInAccount =
          await googleSignIn.signIn();
      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );
      final result = await auth.signInWithCredential(credential);
      final User user = result.user;
      await Database().adduser(
        user: Users(
          name: user.displayName,
          phone: user.phoneNumber ?? 'Please enter phone number',
          iscomp: false,
          isdriver: false,
          location: null,
          isavalable: false,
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

  Future newuser({
    @required String email,
    @required String password,
    @required Users users,
    @required File file,
  }) async {
    try {
      final connection = await Connectivity().checkConnectivity();
      if (connection == ConnectivityResult.none) {
        return 'no internet connection';
      }
      final result = await auth.createUserWithEmailAndPassword(
          email: email, password: password);
      final User user = result.user;
      await Database().adduser(user: users, uid: user.uid);
      if (users.isdriver) {
        await Storage().putdriverimage(user.uid, file);
      }
    } catch (e) {
      return e.toString();
    }
  }

  // function to sign out with google

  Future signout() async {
    try {
      final connection = await Connectivity().checkConnectivity();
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
