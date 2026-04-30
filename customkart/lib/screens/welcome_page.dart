import 'package:flutter/material.dart';
import 'login_page.dart';
import 'signup_page.dart';

class WelcomePage extends StatelessWidget {

  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5A189A),
              Color(0xFFE0AFA0),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(

          child: Center(

            child: Padding(
              padding: const EdgeInsets.all(25),

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  const Icon(
                    Icons.card_giftcard,
                    size: 110,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "CustomKart",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Personalized Gifts. Perfect Emotions.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 50),

                  buildButton(
                    context,
                    "Login",
                    const LoginPage(),
                  ),

                  const SizedBox(height: 20),

                  buildButton(
                    context,
                    "Sign Up",
                    const SignupPage(),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildButton(
    BuildContext context,
    String text,
    Widget page,
  ) {

    return SizedBox(

      width: double.infinity,

      child: ElevatedButton(

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF5A189A),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(35),
          ),
        ),

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );

        },

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

      ),

    );
  }
}