import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> with TickerProviderStateMixin {
  int? selectedIndex;

  // Categories data with colors
  final List<Map<String, dynamic>> categories = const [
    {
      "title": "Refurbish Computer & Laptops",
      "icon": Icons.computer_rounded,
      "color": Color(0xFF6366F1),
      "lightColor": Color(0xFFEEF2FF)
    },
    {
      "title": "Toys & Games",
      "icon": Icons.toys_rounded,
      "color": Color(0xFFEC4899),
      "lightColor": Color(0xFFFDF2F8)
    },
    {
      "title": "Home & Appliance",
      "icon": Icons.kitchen_rounded,
      "color": Color(0xFF10B981),
      "lightColor": Color(0xFFECFDF5)
    },
    {
      "title": "Electronics",
      "icon": Icons.electrical_services_rounded,
      "color": Color(0xFFF59E0B),
      "lightColor": Color(0xFFFEF3C7)
    },
    {
      "title": "Mobile Phone",
      "icon": Icons.smartphone_rounded,
      "color": Color(0xFF8B5CF6),
      "lightColor": Color(0xFFF5F3FF)
    },
    {
      "title": "Mobile Accessories",
      "icon": Icons.headset_rounded,
      "color": Color(0xFF06B6D4),
      "lightColor": Color(0xFFCFFAFE)
    },
    {
      "title": "Computer Accessories",
      "icon": Icons.memory_rounded,
      "color": Color(0xFFEF4444),
      "lightColor": Color(0xFFFEF2F2)
    },
    {
      "title": "Laptop & Accessories",
      "icon": Icons.laptop_mac_rounded,
      "color": Color(0xFF84CC16),
      "lightColor": Color(0xFFF7FEE7)
    },
    {
      "title": "Gadget",
      "icon": Icons.watch_rounded,
      "color": Color(0xFF14B8A6),
      "lightColor": Color(0xFFF0FDFA)
    },
  ];

  // Example subcategories for demo
  final Map<String, List<String>> subCategories = {
    "Refurbish Computer & Laptops": [
      "Refurbished Laptops",
      "Refurbished Desktops",
      "Workstations",
      "Gaming PCs"
    ],
    "Toys & Games": [
      "Action Figures",
      "Board Games",
      "Puzzles",
      "Outdoor Games"
    ],
    "Home & Appliance": [
      "Kitchen Appliances",
      "Vacuum Cleaners",
      "Air Conditioners",
      "Washing Machines"
    ],
    "Electronics": [
      "Televisions",
      "Speakers",
      "Cameras",
      "Wearables"
    ],
    "Mobile Phone": [
      "Smartphones",
      "Feature Phones",
      "5G Phones",
      "Foldable Phones"
    ],
    "Mobile Accessories": [
      "Chargers",
      "Power Banks",
      "Earphones",
      "Covers & Cases"
    ],
    "Computer Accessories": [
      "Keyboards",
      "Mice",
      "Monitors",
      "Storage Devices"
    ],
    "Laptop & Accessories": [
      "Laptops",
      "Docking Stations",
      "Laptop Bags",
      "Cooling Pads"
    ],
    "Gadget": [
      "Smartwatches",
      "Fitness Bands",
      "VR Headsets",
      "Drones"
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedIndex == null
            ? "Categories"
            : categories[selectedIndex!]["title"]),
        backgroundColor: Colors.deepPurple,
        leading: selectedIndex != null
            ? IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() => selectedIndex = null);
          },
        )
            : null,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (child, animation) {
          final offsetAnimation = Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(animation);
          return SlideTransition(position: offsetAnimation, child: child);
        },
        child: selectedIndex == null
            ? _buildCategoryList()
            : _buildSubCategoryList(selectedIndex!),
      ),
      backgroundColor: const Color(0xFFF8FAFC),
    );
  }

  Widget _buildCategoryList() {
    return ListView.builder(
      key: const ValueKey("categories_list"),
      padding: const EdgeInsets.all(20),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildCategoryCard(context, index),
        );
      },
    );
  }

  Widget _buildSubCategoryList(int index) {
    final category = categories[index];
    final subs = subCategories[category["title"]] ?? [];

    return ListView.builder(
      key: const ValueKey("subcategories_list"),
      padding: const EdgeInsets.all(20),
      itemCount: subs.length,
      itemBuilder: (context, i) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: category["lightColor"],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(category["icon"], color: category["color"]),
                const SizedBox(width: 12),
                Text(
                  subs[i],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: category["color"],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryCard(BuildContext context, int index) {
    final category = categories[index];

    return GestureDetector(
      onTap: () {
        setState(() => selectedIndex = index);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: category["color"].withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 8),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              _buildCategoryIcon(category),
              const SizedBox(width: 16),
              Expanded(child: _buildCategoryText(category)),
              _buildArrowIcon(category),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(Map<String, dynamic> category) {
    return Hero(
      tag: "category_icon_${category["title"]}",
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: category["lightColor"],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: category["color"].withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Icon(
          category["icon"],
          color: category["color"],
          size: 28,
        ),
      ),
    );
  }

  Widget _buildCategoryText(Map<String, dynamic> category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category["title"],
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
            letterSpacing: -0.5,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          "Explore products",
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildArrowIcon(Map<String, dynamic> category) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: category["color"].withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: category["color"],
      ),
    );
  }
}

