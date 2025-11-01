import 'package:btech_bazaar/authentication/login_and_signup_screen.dart';
import 'package:btech_bazaar/authentication/service_authentication/ServiceLoginAndSignUpScreen.dart';
import 'package:btech_bazaar/splash_screen/welcome_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../view/dashboard/bottom_navigation_bar.dart';

class SplashProvider with ChangeNotifier {

  Future<void> initializeApp(BuildContext context) async {
    // Simulate initialization delay

    await Future.delayed(const Duration(seconds: 3));

    // Navigate to HomeScreen when done
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ModernBottomNavigationBar()),

    );
  }
}

