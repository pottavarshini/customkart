import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SellerProfilePage extends StatefulWidget {
  const SellerProfilePage({super.key});

  @override
  State<SellerProfilePage> createState() => _SellerProfilePageState();
}

class _SellerProfilePageState extends State<SellerProfilePage> {
  @override
  Widget build(BuildContext context) {

    late String sellername = "sellername";



    Future<void> get_seller_details() async {
      String url = "";
      final response = await http.get(Uri.parse(url));
      if(response.statusCode==200){
        setState(() {
          sellername = jsonDecode(response.body)['OWNER'].toString();
        });
      }else{

      }
    }

      return Scaffold(
      appBar: AppBar(
        title: const Text("Seller Profile"),
        backgroundColor: const Color(0xFF5A189A),
      ),

      body: Padding(
        padding:  EdgeInsets.all(16),

        child: Column(
          children:  [

            ListTile(
              leading: Icon(Icons.person),
              title: Text("Seller Name"),
              subtitle: Text(sellername),
            ),

            ListTile(
              leading: Icon(Icons.email),
              title: Text("Email"),
              subtitle: Text("seller@email.com"),
            ),

            ListTile(
              leading: Icon(Icons.location_on),
              title: Text("Address"),
              subtitle: Text("Visakhapatnam, India"),
            ),
          ],
        ),
      ),
    );
  }
}