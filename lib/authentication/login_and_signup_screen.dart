import 'package:btech_bazaar/components/custom_texfield.dart';
import 'package:btech_bazaar/components/main_app_button.dart';
import 'package:btech_bazaar/resources/ImageAssets/ImageAssets.dart';
import 'package:btech_bazaar/view/dashboard/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:provider/provider.dart';

import 'authentication_provider.dart';


class LoginAndSignupScreen extends StatelessWidget {
  const LoginAndSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<AuthenticationProvider>(
        builder: (context, auth, child) {
          final isLogin = auth.isLogin;

          // controllers
          final fNameController = TextEditingController();
          final lNameController = TextEditingController();
          final emailController = TextEditingController();
          final phoneController = TextEditingController();
          final passwordController = TextEditingController();

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                      onTap: (){
                        Get.to(ModernBottomNavigationBar());
                      },
                      child: Image(image: AssetImage(ImageAssets.logo),height: 100,)),
                  Text(
                    isLogin ? "Login" : "Register",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Registration fields
                  if (!isLogin) ...[
                    CustomTextField(
                        controller: fNameController,
                        hintText: "First Name",
                        prefixIcon: Icons.person),
                    CustomTextField(
                        controller: lNameController,
                        hintText: "Last Name",
                        prefixIcon: Icons.person_outline),
                    CustomTextField(
                        controller: phoneController,
                        hintText: "Phone",
                        prefixIcon: Icons.phone),
                  ],

                  // Common fields
                  CustomTextField(
                      controller: emailController,
                      hintText: "Email",
                      prefixIcon: Icons.email),
                  CustomTextField(
                      controller: passwordController,
                      hintText: "Password",
                      prefixIcon: Icons.lock,
                     ),

                  const SizedBox(height: 20),

                  auth.isLoading
                      ? const CircularProgressIndicator()
                      : MainAppButton(
                    title: isLogin ? "Login" : "Register",
                    onPressed: () {
                      if (isLogin) {
                        auth.login(
                          context: context,
                          emailOrPhone: emailController.text.trim(),
                          password: passwordController.text.trim(),
                        );
                      } else {
                        auth.register(
                          context: context,
                          fName: fNameController.text.trim(),
                          lName: lNameController.text.trim(),
                          email: emailController.text.trim(),
                          phone: phoneController.text.trim(),
                          password: passwordController.text.trim(),
                        );
                      }
                    },
                  ),

                  TextButton(
                    onPressed: () {
                      auth.toggleAuthMode();
                    },
                    child: Text(
                      isLogin
                          ? "Don’t have an account? Register"
                          : "Already have an account? Login",
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
