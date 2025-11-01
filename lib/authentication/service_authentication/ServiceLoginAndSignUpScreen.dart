import 'package:btech_bazaar/authentication/service_authentication/service_authentication.dart';
import 'package:btech_bazaar/components/custom_texfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart' show Consumer;

import '../../components/main_app_button.dart';
import '../../resources/ImageAssets/ImageAssets.dart';
import '../../view/dashboard/bottom_navigation_bar.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Serviceloginandsignupscreen extends StatelessWidget {
  const Serviceloginandsignupscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Consumer<ServiceAuthentication>(
        builder: (context, auth, child) {
          final nameController = TextEditingController();
          final emailController = TextEditingController();
          final phoneController = TextEditingController();
          final addressController = TextEditingController();
          final passwordController = TextEditingController();

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {},
                      child: const Image(
                        image: AssetImage(ImageAssets.logo),
                        height: 100,
                      ),
                    ),
                    Text(
                      auth.isLogin ? "Login" : "Register",
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),

                    if (!auth.isLogin) ...[
                      CustomTextField(
                        controller: nameController,
                        hintText: 'Name',
                        prefixIcon: Icons.account_circle_rounded,
                      ),
                      CustomTextField(
                        controller: phoneController,
                        hintText: 'Mobile',
                        prefixIcon: Icons.phone,
                      ),
                      CustomTextField(
                        controller: addressController,
                        hintText: 'Address',
                        prefixIcon: Icons.not_listed_location_rounded,
                      ),
                    ],

                    CustomTextField(
                      controller: emailController,
                      hintText: 'Email',
                      prefixIcon: Icons.email,
                    ),
                    CustomTextField(
                      controller: passwordController,
                      hintText: 'Password',
                      prefixIcon: Icons.lock,
                      // obscureText: true,
                    ),

                    const SizedBox(height: 20),

                    if (auth.loading)
                      const CircularProgressIndicator()
                    else
                      MainAppButton(
                        onPressed: () {
                          if (auth.isLogin) {
                            auth.login(
                              context: context,
                              email: emailController.text.trim(),
                              password: passwordController.text.trim(),
                            );
                          } else {
                            auth.registerCustomer(
                              name: nameController.text.trim(),
                              email: emailController.text.trim(),
                              mobile: phoneController.text.trim(),
                              password: passwordController.text.trim(),
                              address: addressController.text.trim(),
                            );
                          }
                        },
                        title: auth.isLogin ? "Login" : "Register",
                      ),

                    const SizedBox(height: 10),

                    TextButton(
                      onPressed: () => auth.toggle(),
                      child: Text(
                        auth.isLogin
                            ? "Don't have an account? Register"
                            : "Already have an account? Login",
                      ),
                    ),

                    if (auth.errorMessage != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        auth.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],

                    if (auth.customerData != null) ...[
                      const SizedBox(height: 20),
                      Text("Welcome, ${auth.customerData!["name"]}"),
                    ]
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}