import 'dart:convert';

import 'package:btech_bazaar/view/service_app_view/service_category_details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../components/service_components/service_carousal_img_widget.dart';
import '../../components/service_components/services_categories_widget.dart';
import '../../model/service_model/cart_model.dart';
import '../../model/service_model/category_details_model.dart';
class ServiceApiProvider with ChangeNotifier {
  List<BannerModel> _banners = [];
  bool _isLoading = false;

  List<BannerModel> get banners => _banners;
  bool get isLoading => _isLoading;

  Future<void> fetchBanners() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse("https://services.vtechbazaar.com/api/get-banner"),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        List<dynamic> data = jsonData["data"];

        _banners = data.map((e) => BannerModel.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint("Error fetching banners: $e");
    }

    _isLoading = false;
    notifyListeners();
  }


  List<ServiceCategory> _categories = [];
  // bool _isLoading = false;

  List<ServiceCategory> get categories => _categories;
  Future<void> fetchServiceCategories({String? search}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final uri = Uri.parse("https://services.vtechbazaar.com/api/get-service-category");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        List<dynamic> data = jsonData["data"];

        _categories = data.map((e) => ServiceCategory.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint("Error fetching categories: $e");
    }

    _isLoading = false;
    notifyListeners();
  }


  CategoryDetailModel? _serviceCategoryDetails;
  CategoryDetailModel? get serviceCategoryDetails => _serviceCategoryDetails;
  Future<void> fetchServiceCategoriesDetails(String slugname) async {
    _isLoading = true;
    notifyListeners();

    try {
      final uri = Uri.parse(
          "https://services.vtechbazaar.com/api/service-details/$slugname");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        _serviceCategoryDetails = CategoryDetailModel.fromJson(jsonData);
      }
    } catch (e) {
      debugPrint("Error fetching category details: $e");
    }

    _isLoading = false;
    notifyListeners();
  }
  Map<int, int> _serviceQuantities = {};

  int getServiceQuantity(int serviceId) {
    return _serviceQuantities[serviceId] ?? 0;
  }

  void incrementQuantity(int serviceId) {
    _serviceQuantities[serviceId] = (_serviceQuantities[serviceId] ?? 0) + 1;
    notifyListeners();
  }

  void decrementQuantity(int serviceId) {
    if ((_serviceQuantities[serviceId] ?? 0) > 0) {
      _serviceQuantities[serviceId] = _serviceQuantities[serviceId]! - 1;
      notifyListeners();
    }
  }

  void resetQuantity(int serviceId) {
    _serviceQuantities[serviceId] = 0;
    notifyListeners();
  }

  Future<bool> addToCart({
    required int categoryId,
    required int subCategoryId,
    required int serviceId,
    required int price,
    required int quantity,
    required BuildContext context,
  }) async {
    final url = Uri.parse("https://services.vtechbazaar.com/api/add-to-cart");
    final prefs = await SharedPreferences.getInstance();
    final userID = prefs.getInt("user_id") ?? 0;

    try {
      final response = await http.post(
        url,
        body: {
          "category_id": categoryId.toString(),
          "sub_category_id": subCategoryId.toString(),
          "service_id": serviceId.toString(),
          "price": price.toString(),
          "user_id": userID.toString(), // ✅ convert int → String
          "quantity": quantity.toString(),
        },
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(jsonData["message"] ?? "Added to cart")),
        );

        // Reset quantity after successful cart addition
        resetQuantity(serviceId);

        return jsonData["status"] ?? false;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to add to cart")),
        );
      }
    } catch (e) {
      debugPrint("Add to cart error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
    return false;
  }


  Future<CartResponse?> fetchCart() async {
    final prefs = await SharedPreferences.getInstance();
      var  userID  = prefs.getInt("user_id");
    final url = Uri.parse("https://services.vtechbazaar.com/api/show-cart?user_id=$userID");
    // (use your actual endpoint for fetching cart)

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        print("::::::::::::::::::::::::::"+response.body);
        return CartResponse.fromJson(jsonData);
      } else {
        print(response.body);
        debugPrint("Failed to fetch cart: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error fetching cart: $e");
    }
    return null;
  }

  Future<Map<String, dynamic>?> completeOrder({
    required List<Map<String, dynamic>> items,

    required String date,
    required String slot,
    required String stateName,
    required String cityName,
  }) async {
    const String url = "https://services.vtechbazaar.com/api/complete-order";
    final prefs = await SharedPreferences.getInstance();
    var  userID  = prefs.getInt("user_id");
    try {
      var requestBody = {
        "user_id": userID.toString(),
        "date": date,
        "slot": slot,
        "state_name": stateName,
        "city_name": cityName,
      };

      // add items dynamically
      for (int i = 0; i < items.length; i++) {
        requestBody["items[$i][cart_id]"] = items[i]["cart_id"].toString();
        requestBody["items[$i][service_id]"] = items[i]["service_id"].toString();
        requestBody["items[$i][category_id]"] = items[i]["category_id"].toString();
        requestBody["items[$i][sub_category_id]"] =
            items[i]["sub_category_id"].toString();
        requestBody["items[$i][price]"] = items[i]["price"].toString();
      }

      final response = await http.post(Uri.parse(url), body: requestBody);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data;
      } else {
        debugPrint("Booking failed with status: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error booking service: $e");
    }
    return null;
  }

}