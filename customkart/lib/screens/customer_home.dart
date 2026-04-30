import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'cart_page.dart';
import 'profile_page.dart';
import 'order_page.dart';

class CustomerHomePage extends StatefulWidget {
  const CustomerHomePage({super.key});

  @override
  State<CustomerHomePage> createState() => _CustomerHomePageState();
}

class _CustomerHomePageState extends State<CustomerHomePage> {
  late Future<List<Map<String, dynamic>>> _productsFuture;

  List<Map<String, dynamic>> cart = [];
  bool isAiLoading = false;

  @override
  void initState() {
    super.initState();
    _productsFuture = ApiService.getProducts();
  }

  void refreshProducts() {
    setState(() {
      _productsFuture = ApiService.getProducts();
    });
  }

  // ==============================
  // AI GIFT SUGGESTIONS
  // ==============================

  Future<void> showAiSuggestion() async {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Ask AI for Gift Ideas"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "e.g., Birthday gift for mom",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              setState(() => isAiLoading = true);

              try {
                var suggestions =
                await ApiService.getGiftSuggestion(controller.text);

                setState(() => isAiLoading = false);

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("AI Suggestions"),
                    content: SizedBox(
                        width: double.maxFinite,
                        child: Text(suggestions.toString())),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      )
                    ],
                  ),
                );
              } catch (e) {
                if (!mounted) return;
                setState(() => isAiLoading = false);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error: $e")),
                );
              }
            },
            child: const Text("Ask"),
          ),
        ],
      ),
    );
  }

  // ==============================
  // ADD TO CART
  // ==============================

  void addToCart(Map<String, dynamic> product) {
    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${product["name"]} added to cart")),
    );
  }

  // ==============================
  // UI
  // ==============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1E6),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepOrange,
        icon: const Icon(Icons.shopping_cart),
        label: Text("Cart (${cart.length})"),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CartPage(cart: cart),
            ),
          );
        },
      ),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5A189A),
        title: const Text("CustomerKart"),
        actions: [
          IconButton(
            icon: const Icon(Icons.smart_toy),
            onPressed: showAiSuggestion,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: refreshProducts,
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfilePage(),
                ),
              );
            },
          ),
        ],
      ),

      body: Stack(
        children: [
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _productsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Center(
                  child: Text("Error loading products"),
                );
              }

              final products = snapshot.data ?? [];

              if (products.isEmpty) {
                return const Center(
                  child: Text(
                    "No products found",
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              return ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];

                  return Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network(
                          product["image"] ?? "",
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 180,
                            color: Colors.grey[300],
                            child: const Icon(Icons.image, size: 50),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product["name"] ?? "",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "₹${product["price"]}",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // BUTTON ROW

                              Row(
                                children: [

                                  Expanded(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.deepOrange,
                                      ),
                                      onPressed: () => addToCart(product),
                                      child: const Text("Add to Cart"),
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                OrderPage(product: product),
                                          ),
                                        );
                                      },
                                      child: const Text("Order Now"),
                                    ),
                                  ),

                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),

          if (isAiLoading)
            Container(
              color: Colors.black.withOpacity(0.4),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}

// ==============================
// API SERVICE
// ==============================

class ApiService {
  static const String baseUrl = "http://10.0.2.2:5000";

  static Future<List<Map<String, dynamic>>> getProducts() async {
    final url = Uri.parse("$baseUrl/products");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      if (decoded is List) {
        return List<Map<String, dynamic>>.from(decoded);
      } else if (decoded is Map && decoded["products"] is List) {
        return List<Map<String, dynamic>>.from(decoded["products"]);
      }
    }

    return [];
  }

  static Future<String> getGiftSuggestion(String query) async {
    final url = Uri.parse("$baseUrl/ai_suggest");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"query": query}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final aiText = data['response'] ?? "";
      return aiText;
    }

    return "Error: ${response.statusCode}";
  }
}