import 'package:btech_bazaar/components/home_component/carousalImageWidget.dart';
import 'package:btech_bazaar/components/home_component/categories_widget.dart';
import 'package:btech_bazaar/components/widgets/product_card_widget.dart';
import 'package:btech_bazaar/view/categories_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/custom_appbar.dart';
import '../../components/drawer_widet.dart';
import '../../components/home_component/new_arrival_widget.dart';
import 'vendors_screen.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final seachContontroller = TextEditingController();

  final List<Map<String, String>> dummyProducts = [
    {
      "name": "Smartphone",
      "price": "499",
      "description": "Latest Android smartphone with 128GB storage.",
      "image":
      "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500"
    },
    {
      "name": "Wireless Headphones",
      "price": "99",
      "description": "Noise cancelling wireless headphones with 30hr battery.",
      "image":
      "https://images.unsplash.com/photo-1585386959984-a41552231634?w=500"
    },
    {
      "name": "Laptop",
      "price": "999",
      "description": "Powerful laptop with Intel i7 and 16GB RAM.",
      "image":
      "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(userName: "User Acc", onCategoriesPressed: (){
        Get.to(CategoriesScreen());
      }),
      drawer: const DrawerWidget(),
      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            const CarousalImageWidget(),
            const CategoriesWidget(), // ✅ no extra space now

            NewArrivalWidget(),
            ...dummyProducts.map((product) {
              return ProductCardWidget(
                productname: product["name"]!,
                productprice: product["price"]!,
                productsmallDecription: product["description"]!,
                networkImage: product["image"]!,
              );
            }).toList(),

            SizedBox(height: 100,)
          ],
        ),
      ),
    );
  }
}