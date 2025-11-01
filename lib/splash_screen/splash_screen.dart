import 'package:btech_bazaar/splash_screen/splash_provider.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../resources/ImageAssets/ImageAssets.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final splashProvider = Provider.of<SplashProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      splashProvider.initializeApp(context);
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<SplashProvider>(
        builder: (context, splashProvider, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ImageAssets.logo, // Replace with your asset
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 20),
                const CircularProgressIndicator(
                  color: Color(0xFF0097A7),
                  strokeWidth: 3.0,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
