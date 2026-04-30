import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  final List<Map<String, dynamic>> cart;

  const CartPage({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {

    double total = 0;

    for (var item in cart) {
      total += (item["price"] is String)
          ? double.tryParse(item["price"]) ?? 0
          : (item["price"] as num).toDouble();
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5A189A),
        title: const Text("Your Cart"),
      ),

      body: cart.isEmpty
          ? const Center(
        child: Text(
          "Cart is empty",
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {

                var item = cart[index];

                return ListTile(
                  title: Text(item["name"] ?? ""),
                  subtitle: Text("₹${item["price"]}"),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [

                Text(
                  "Total: ₹$total",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text("Order Placed!"),
                        ),
                      );
                    },
                    child: const Text("Checkout"),
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}