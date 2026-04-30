import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'screens/welcome_page.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const CustomKartApp());
}

class CustomKartApp extends StatelessWidget {
  const CustomKartApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'CustomKart',

      theme: ThemeData(
        primaryColor: const Color(0xFF5A189A),
      ),

      home: WelcomePage(),

    );
  }
}