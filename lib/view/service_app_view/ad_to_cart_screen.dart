import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../model/service_model/cart_model.dart';
import '../../provider/service/service_provider.dart';


class AddToCartScreen extends StatefulWidget {
  const AddToCartScreen({super.key});

  @override
  State<AddToCartScreen> createState() => _AddToCartScreenState();
}

class _AddToCartScreenState extends State<AddToCartScreen> {
  CartResponse? cartResponse;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final provider = Provider.of<ServiceApiProvider>(context, listen: false);
    final resp = await provider.fetchCart();
    setState(() {
      cartResponse = resp;
      loading = false;
    });
  }

  Future<void> _bookService() async {
    if (cartResponse == null || cartResponse!.cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No items in cart")),
      );
      return;
    }

    final provider = Provider.of<ServiceApiProvider>(context, listen: false);

    // Prepare items payload
    final items = cartResponse!.cart.map((item) {
      return {
        "cart_id": item.id,
        "service_id": item.serviceId,
        "category_id": item.categoryId,
        "sub_category_id": item.subCategoryId,
        "price": item.price,
      };
    }).toList();

    setState(() => loading = true);

    final result = await provider.completeOrder(
      items: items,
      date: "2025-09-11",
      slot: "11:00 AM - 01:00 PM",
      stateName: "Maharashtra",
      cityName: "Nashik",
    );

    setState(() => loading = false);

    if (result != null && result['status'] == true) {
      print(result['message']);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? "Booking successful")),
      );

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Success"),
          content: Text("Order ID: ${result['order_id']}"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Booking failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (cartResponse == null) {
      return const Scaffold(
        body: Center(child: Text("Could not load cart")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartResponse!.cart.length,
              itemBuilder: (context, index) {
                final item = cartResponse!.cart[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      item.service.image,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image_not_supported),
                    ),
                    title: Text(item.service.name),
                    subtitle: Text(
                      "Qty: ${item.quantity} | Price: ₹${item.price} | Total: ${item.total}",
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: _bookService,
              icon: const Icon(Icons.check_circle),
              label: const Text("Book Now"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

