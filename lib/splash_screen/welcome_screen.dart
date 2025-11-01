import 'package:btech_bazaar/authentication/login_and_signup_screen.dart';
import 'package:btech_bazaar/authentication/service_authentication/ServiceLoginAndSignUpScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeScreen extends StatelessWidget {

  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                // Login as Service App
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.build, color: Colors.white),
                  label: const Text(
                    'Login as Service App',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  onPressed: () => Get.to(Serviceloginandsignupscreen()),
                ),
                const SizedBox(height: 20),

                // Login as Betach Bazaar App
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.store, color: Colors.white),
                  label: const Text(
                    'Login as Betach Bazaar App',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  onPressed: () => Get.to(LoginAndSignupScreen()),
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }
}
