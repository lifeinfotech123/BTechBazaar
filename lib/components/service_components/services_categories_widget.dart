
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../provider/service/service_provider.dart';
import '../../view/service_app_view/ad_to_cart_screen.dart';
import '../../view/service_app_view/service_category_details_screen.dart';


class ServicesCategoriesWidget extends StatefulWidget {
  const ServicesCategoriesWidget({super.key});

  @override
  State<ServicesCategoriesWidget> createState() => _ServicesCategoriesWidgetState();

  static Widget _buildCategoryCard({
    required String image,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.08),
                  spreadRadius: 0.5,
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.network(
                  image,
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 22, color: Colors.grey),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildShowMoreCard() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.08),
                spreadRadius: 0.5,
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.keyboard_arrow_down, size: 22, color: Colors.blue),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Show More',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

class _ServicesCategoriesWidgetState extends State<ServicesCategoriesWidget> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<ServiceApiProvider>(context, listen: false).fetchServiceCategories());
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceApiProvider>(context);

    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.categories.isEmpty) {
      return const Center(child: Text("No categories available"));
    }

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              for (var item in provider.categories)
                SizedBox(
                  width: (constraints.maxWidth - 80) / 5, // ✅ 5 per row
                  child: ServicesCategoriesWidget._buildCategoryCard(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ServiceCategoryDetailsScreen(
                            slug: item.slug,
                            title: item.serviceName,
                          ),
                        ),
                      );
                    },
                    image: item.image,
                    title: item.serviceName,
                  ),
                ),
              SizedBox(
                width: (constraints.maxWidth - 80) / 5,
                child: ServicesCategoriesWidget._buildShowMoreCard(),
              ),
              ElevatedButton(onPressed: (){
                Get.to(AddToCartScreen());
              }, child: Text('data')),
            ],
          );
        },
      ),
    );
  }
}






class ServiceCategory {
  final String serviceName;
  final String slug;
  final String image;

  ServiceCategory({
    required this.serviceName,
    required this.slug,
    required this.image,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) {
    return ServiceCategory(
      serviceName: json['service_name'] ?? '',
      slug: json['slug'] ?? '',
      image: json['image'] ?? '',
    );
  }
}