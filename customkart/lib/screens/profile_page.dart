import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(

      backgroundColor: const Color(0xFFFFF1E6),

      /// ✅ AppBar with Back Arrow
      appBar: AppBar(
        backgroundColor: const Color(0xFF5A189A),
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // goes back to previous page
          },
        ),
      ),

      body: SingleChildScrollView(

        child: Column(

          children: [

            const SizedBox(height: 30),

            /// Profile icon
            CircleAvatar(
              radius: 50,
              backgroundColor: const Color(0xFF5A189A),
              child: const Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            /// Name
            Text(
              user?.email?.split("@")[0] ?? "Customer",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            /// Email
            Text(
              user?.email ?? "",
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            buildTile(Icons.list_alt, "My Orders"),
            buildTile(Icons.location_on, "Saved Addresses"),
            buildTile(Icons.payment, "Payment Methods"),
            buildTile(Icons.favorite, "Wishlist"),
            buildTile(Icons.settings, "Settings"),

          ],
        ),
      ),
    );
  }

  Widget buildTile(IconData icon, String title) {

    return Container(

      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: ListTile(

        leading: Icon(
          icon,
          color: const Color(0xFF5A189A),
        ),

        title: Text(title),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),

        onTap: () {
          // you can add navigation later
        },

      ),
    );
  }
}