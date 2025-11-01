import 'dart:convert';

import 'package:btech_bazaar/authentication/service_authentication/ServiceLoginAndSignUpScreen.dart';
import 'package:btech_bazaar/view/dashboard/bottom_navigation_bar.dart';
import 'package:btech_bazaar/view/dashboard/services_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../resources/utils.dart';
class ServiceAuthentication with ChangeNotifier {
  bool isLogin = true;
  bool _loading = false;
  String? errorMessage;
  Map<String, dynamic>? customerData;

  bool get loading => _loading;

  void toggle() {
    isLogin = !isLogin;
    notifyListeners();
  }

  Future<void> _saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', userId);
  }

  Future<void> registerCustomer({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String address,
  }) async {
    _loading = true;
    notifyListeners();

    const url = "https://services.vtechbazaar.com/api/register-customer";
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "name": name,
          "email": email,
          "mobile": mobile,
          "password": password,
          "address": address,
        },
      );

      final data = jsonDecode(response.body);
      print("📦 Register Response: $data");

      if (data["status"] == true) {
        final customer = data["customer"];
        if (customer != null && customer["id"] != null) {
          await _saveUserId(customer["id"].toString());
        }

        customerData = customer;
        errorMessage = null;

        Utils.showSuccessSnackBar(
          context: Get.context!,
          message: data["message"] ?? "Registration successful!",
        );

        Get.to(() =>  ServicesScreen());
      } else {
        errorMessage = data["errors"]?.toString();
        Utils.showErrorSnackBar(
          context: Get.context!,
          message: data["message"] ?? "Registration failed!",
        );
      }
    } catch (e) {
      errorMessage = e.toString();
      Utils.showErrorSnackBar(
        context: Get.context!,
        message: "Error: $e",
      );
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    _loading = true;
    notifyListeners();

    const url = "https://services.vtechbazaar.com/api/login-customer";

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "email": email,
          "password": password,
        },
      );

      print("📦 Login Response: ${response.body}");
      _loading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data["status"] == true) {
          final customer = data["customer"];
          if (customer != null && customer["id"] != null) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setInt("user_id", customer["id"]);
            print("✅ User ID saved: ${customer["id"]}");
          }

          customerData = customer;
          errorMessage = null;

          Utils.showSuccessSnackBar(
            context: context,
            message: data["message"] ?? "Login successful!",
          );

          Get.to(() =>  ServicesScreen());
        } else {
          Utils.showErrorSnackBar(
            context: context,
            message: data["message"] ?? "Invalid credentials.",
          );
        }
      } else {
        Utils.showErrorSnackBar(
          context: context,
          message: "Server error: ${response.statusCode}",
        );
      }
    } catch (e) {
      _loading = false;
      notifyListeners();
      Utils.showErrorSnackBar(
        context: context,
        message: "Something went wrong: $e",
      );
    }
  }
}