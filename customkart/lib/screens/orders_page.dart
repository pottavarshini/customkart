import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        backgroundColor: Colors.deepPurple,
      ),

      body: FutureBuilder<List<dynamic>>(

        // ✅ correct API function
        future: ApiService.getSellerOrders(user.uid),

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error loading orders"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Orders Found"));
          }

          final orders = snapshot.data!;

          return ListView.builder(
            itemCount: orders.length,

            itemBuilder: (context, index) {

              final order = orders[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),

                elevation: 4,

                child: ListTile(

                  // Product Image
                  leading: order["image"] != null
                      ? Image.network(
                    order["image"],
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  )
                      : const Icon(Icons.image_not_supported),

                  // Product Name
                  title: Text(
                    order["name"] ?? "No Name",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const SizedBox(height: 4),

                      Text("Price: ₹${order["price"]}"),

                      const SizedBox(height: 4),

                      if (order["order_date"] != null)
                        Text(
                          "Date: ${order["order_date"]}",
                          style: const TextStyle(fontSize: 12),
                        ),

                      const SizedBox(height: 4),

                      // Order Status
                      Text(
                        "Status: ${order["status"] ?? "Order Placed"}",
                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}