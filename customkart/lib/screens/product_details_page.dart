import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {

  final Map product;

  const ProductDetailsPage({super.key, required this.product});

  Widget buildImage(String? url) {

    if (url == null || url.isEmpty) {

      return Container(
        height: 250,
        color: Colors.grey,
        child: const Icon(Icons.image_not_supported, size: 50),
      );

    }

    return Image.network(
      url,
      height: 250,
      width: double.infinity,
      fit: BoxFit.cover,
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(product["name"] ?? ""),
        backgroundColor: const Color(0xFF5A189A),
      ),

      body: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          buildImage(product["image"]),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "₹${product["price"]}",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.green,
              ),
            ),
          ),

        ],

      ),

    );

  }

}