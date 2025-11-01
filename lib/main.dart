import 'package:btech_bazaar/authentication/authentication_provider.dart';
import 'package:btech_bazaar/provider/service/service_provider.dart';
import 'package:btech_bazaar/splash_screen/splash_provider.dart';
import 'package:btech_bazaar/splash_screen/splash_screen.dart';
import 'package:btech_bazaar/view/dashboard/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'authentication/service_authentication/service_authentication.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<SplashProvider>(
          create: (_) => SplashProvider(),
        ),
        ChangeNotifierProvider<AuthenticationProvider>(
          create: (_) => AuthenticationProvider(),
        ),
        ChangeNotifierProvider<ServiceAuthentication>(
          create: (_) => ServiceAuthentication(),
        ),
        ChangeNotifierProvider<ServiceApiProvider>(
          create: (_) => ServiceApiProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashScreen(),
    );
  }
}
