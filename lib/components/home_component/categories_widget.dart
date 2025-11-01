import 'package:flutter/material.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': Icons.build_circle, 'title': 'Refurbish Co...', 'color': Colors.orange},
      {'icon': Icons.toys, 'title': 'Toys & Games', 'color': Colors.teal},
      {'icon': Icons.home, 'title': 'Home & Appliances', 'color': Colors.blue},
      {'icon': Icons.security, 'title': 'Security System', 'color': Colors.orange},
      {'icon': Icons.electrical_services, 'title': 'Electronics', 'color': Colors.deepPurple},
      {'icon': Icons.phone_android, 'title': 'Mobile Phone', 'color': Colors.green},
      {'icon': Icons.computer, 'title': 'Computer', 'color': Colors.teal},
      {'icon': Icons.laptop, 'title': 'Laptops', 'color': Colors.deepPurple},
      {'icon': Icons.devices, 'title': 'Gadget', 'color': Colors.pink},
    ];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              for (var item in categories)
                SizedBox(
                  width: (constraints.maxWidth - 80) / 5, // ✅ still 5 per row
                  child: _buildCategoryCard(
                    icon: item['icon'] as IconData,
                    title: item['title'] as String,
                    color: item['color'] as Color,
                  ),
                ),
              SizedBox(
                width: (constraints.maxWidth - 80) / 5,
                child: _buildShowMoreCard(),
              ),
            ],
          );
        },
      ),
    );
  }

  static Widget _buildCategoryCard({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8), // 🔹 reduced from 12 → slimmer look
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10), // 🔹 slightly smaller radius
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
            padding: const EdgeInsets.all(6), // 🔹 smaller circle padding
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 22, color: color), // 🔹 smaller icon
          ),
        ),
        const SizedBox(height: 6), // 🔹 less spacing
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11, // 🔹 slightly smaller font
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  static Widget _buildShowMoreCard() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8), // 🔹 reduced padding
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


