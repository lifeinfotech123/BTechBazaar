

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/service/service_provider.dart' show ServiceApiProvider;

class ServiceCategoryDetailsScreen extends StatefulWidget {
  final String slug;
  final String title;

  const ServiceCategoryDetailsScreen({
    super.key,
    required this.slug,
    required this.title,
  });

  @override
  State<ServiceCategoryDetailsScreen> createState() =>
      _ServiceCategoryDetailsScreenState();
}

class _ServiceCategoryDetailsScreenState
    extends State<ServiceCategoryDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<ServiceApiProvider>(context, listen: false)
            .fetchServiceCategoriesDetails(widget.slug));
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceApiProvider>(context);
    final details = provider.serviceCategoryDetails;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : details == null
          ? const Center(child: Text("No details found"))
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (details.data?.cover != null)
              Image.network("https://services.vtechbazaar.com/"+details.data!.cover!,
                  width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(
              details.data?.serviceName ?? '',
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(details.data?.description ?? ''),
            const SizedBox(height: 16),
            if (details.data?.services != null &&
                details.data!.services!.isNotEmpty)
              ...details.data!.services!.map((s) {
                final quantity = provider.getServiceQuantity(s.id ?? 0);
                final totalPrice = (s.price ?? 0) * quantity;

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.network("https://services.vtechbazaar.com/"+
                              s.image.toString() ?? '',
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_not_supported, size: 60),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.name ?? '',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "₹${s.price ?? 0} per service",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Increment/Decrement Controls
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[300]!),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: () {
                                      provider.decrementQuantity(s.id ?? 0);
                                    },
                                    iconSize: 20,
                                    padding: const EdgeInsets.all(8),
                                    constraints: const BoxConstraints(),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    child: Text(
                                      quantity.toString(),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: () {
                                      provider.incrementQuantity(s.id ?? 0);
                                    },
                                    iconSize: 20,
                                    padding: const EdgeInsets.all(8),
                                    constraints: const BoxConstraints(),
                                  ),
                                ],
                              ),
                            ),
                            // Total Price and Add Button
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                if (quantity > 0)
                                  Text(
                                    "Total: ₹$totalPrice",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green,
                                    ),
                                  ),
                                const SizedBox(height: 4),
                                ElevatedButton(
                                  onPressed: quantity > 0
                                      ? () async {
                                    final success =
                                    await provider.addToCart(
                                      categoryId: details.data?.id ?? 0,
                                      subCategoryId: s.subCategoryId ?? 0,
                                      serviceId: s.id ?? 0,
                                      price: s.price ?? 0,
                                      quantity: quantity,
                                      context: context,
                                    );

                                    if (success) {
                                      debugPrint(
                                          "Service added to cart successfully!");
                                    }
                                  }
                                      : null,
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    backgroundColor: quantity > 0
                                        ? Theme.of(context).primaryColor
                                        : Colors.grey,
                                  ),
                                  child: const Text("Add to Cart"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
          ],
        ),
      ),
    );
  }
}