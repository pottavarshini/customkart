import 'package:flutter/material.dart';

class SellerOrdersPage extends StatelessWidget {
  const SellerOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {

    // Temporary static data (later you can load from Firestore)
    String sellerName = "Durga";
    String shopName = "Durga Custom Gifts";

    return Scaffold(

      appBar: AppBar(
        title: const Text("Seller Orders"),
        backgroundColor: const Color(0xFF5A189A),
      ),

      body: Column(
        children: [

          // SELLER INFO CARD
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(15),
            ),

            child: Row(
              children: [

                const Icon(
                  Icons.store,
                  size: 40,
                  color: Color(0xFF5A189A),
                ),

                const SizedBox(width: 15),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Seller: $sellerName",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "Shop: $shopName",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),

                  ],
                )

              ],
            ),
          ),

          // ORDERS TITLE
          const Padding(
            padding: EdgeInsets.only(left: 15, top: 5),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Customer Orders",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5A189A),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ORDERS LIST
          Expanded(
            child: ListView.builder(
              itemCount: 0, // change later when orders exist

              itemBuilder: (context, index) {

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                      )
                    ],
                  ),

                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Product Name",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text("Customer: Name"),

                      Text("Status: Pending"),

                    ],
                  ),

                );

              },
            ),
          ),

        ],
      ),

    );
  }
}