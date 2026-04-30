import 'package:flutter/material.dart';
import '../services/api_service.dart';

class SellerProductsPage extends StatefulWidget {
  const SellerProductsPage({Key? key}) : super(key: key);

  @override
  State<SellerProductsPage> createState() => _SellerProductsPageState();
}

class _SellerProductsPageState extends State<SellerProductsPage> {

  List<Map<String, dynamic>> products = [];
  bool isLoading = true;

  final String baseUrl = "http://10.0.2.2:5000";

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    final data = await ApiService.getSellerProducts();

    setState(() {
      products = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Products")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : products.isEmpty
          ? const Center(child: Text("No products added"))
          : ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: Column(
              children: [
                if (product["image"] != null)
                  Image.network(
                    "$baseUrl/uploads/${product["image"]}",
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ListTile(
                  title: Text(product["name"]),
                  subtitle: Text("₹ ${product["price"]}"),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}