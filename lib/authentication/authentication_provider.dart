import 'package:flutter/foundation.dart';

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../resources/utils.dart';
import '../view/dashboard/bottom_navigation_bar.dart';


class AuthenticationProvider with ChangeNotifier {
  bool _isLoading = false;
  bool _isLogin = true; // true = login, false = register

  bool get isLoading => _isLoading;
  bool get isLogin => _isLogin;

  void toggleAuthMode() {
    _isLogin = !_isLogin;
    notifyListeners();
  }

  Future<void> _saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', userId);
  }


  Future<void> register({
    required BuildContext context,
    required String fName,
    required String lName,
    required String email,
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://www.vtechbazaar.com/api/v1/auth/register");

    try {
      final response = await http.post(
        url,
        body: {
          "f_name": fName,
          "l_name": lName,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data["success"] == true) {
          if (data["user_id"] != null) {
            await _saveUserId(data["user_id"].toString());
          }
          Utils.showSuccessSnackBar(
            context: context,
            // success: true,
            message: data["message"] ?? "Registration successful!",
          );
          Get.to(() => ModernBottomNavigationBar());
        } else {
          Utils.showErrorSnackBar(
            context: context,
            message: data["message"] ?? "Registration failed!",
          );
        }
      } else {
        Utils.showErrorSnackBar(
          context: context,

          message: "Server error: ${response.statusCode}",
        );
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      Utils.showErrorSnackBar(
        context: context,

        message: "Something went wrong: $e",
      );
    }
  }

  Future<void> login({
    required BuildContext context,
    required String emailOrPhone,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://www.vtechbazaar.com/api/v1/auth/login");

    try {
      final response = await http.post(
        url,
        body: {
          "email_or_phone": emailOrPhone,
          "password": password,
          "type": "manual-login",
        },
      );

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data["success"] == true) {
          Utils.showSuccessSnackBar(
            context: context,

            message: data["message"] ?? "Login successful!",
          );
          if (data["user_id"] != null) {
            await _saveUserId(data["user_id"].toString());
          }

          Get.to(() => ModernBottomNavigationBar());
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
      _isLoading = false;
      notifyListeners();
      Utils.showErrorSnackBar(
        context: context,

        message: "Something went wrong: $e",
      );
    }
  }
}

