import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class VendorCardWidget extends StatelessWidget {
  final String name;
  final String backroundImage;
  final String img;
  final String rating;
  final String product;
  final String review;

  const VendorCardWidget({
    super.key,
    required this.name,
    required this.backroundImage,
    required this.img,
    required this.rating,
    required this.product,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias, // makes child respect rounded corners
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner with gradient overlay
          Stack(
            children: [
              Image.network(
                backroundImage,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.4),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              Positioned(
                left: 16,
                bottom: 12,
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  backgroundImage: NetworkImage(img),
                ),
              ),
            ],
          ),

          // Vendor details
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star, size: 18, color: Colors.orange.shade400),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      "Rating",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Reviews & Products as chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  backgroundColor: Colors.red.shade50,
                  label: Text(
                    "$review Reviews",
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  avatar: Icon(Icons.rate_review,
                      size: 18, color: Colors.red.shade700),
                ),
                Chip(
                  backgroundColor: Colors.blue.shade50,
                  label: Text(
                    "$product Products",
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  avatar: Icon(Icons.shopping_bag,
                      size: 18, color: Colors.blue.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
