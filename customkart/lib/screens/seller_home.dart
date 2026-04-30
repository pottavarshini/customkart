import 'package:flutter/material.dart';

import 'seller_products_page.dart';
import 'add_product_page.dart';
import 'seller_orders_page.dart';
import 'seller_profile_page.dart';

class SellerDashboardPage extends StatelessWidget {
  const SellerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1E6),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5A189A),
        title: const Text("CustomKart Seller"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // =========================
            // Welcome Card
            // =========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF5A189A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Welcome Seller 🛍️",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // =========================
            // Grid Navigation
            // =========================
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [

                  // My Products
                  _buildCard(
                    context,
                    icon: Icons.inventory,
                    title: "My Products",
                    onClick: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SellerProductsPage(),
                        ),
                      );
                    },
                  ),

                  // Add Product
                  _buildCard(
                    context,
                    icon: Icons.add_box,
                    title: "Add Product",
                    onClick: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddProductPage(),
                        ),
                      );
                    },
                  ),

                  // Orders
                  _buildCard(
                    context,
                    icon: Icons.shopping_cart,
                    title: "Orders",
                    onClick: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SellerOrdersPage(),
                        ),
                      );
                    },
                  ),

                  // Profile
                  _buildCard(
                    context,
                    icon: Icons.person,
                    title: "Profile",
                    onClick: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SellerProfilePage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // Reusable Card Widget
  // =========================
  Widget _buildCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required VoidCallback onClick,
      }) {
    return InkWell(
      onTap: onClick,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              blurRadius: 4,
              color: Colors.grey,
              offset: Offset(0, 2),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 50,
              color: const Color(0xFF5A189A),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}