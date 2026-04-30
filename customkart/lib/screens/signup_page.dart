import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  String role = "Customer";

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> signupUser() async {

    String name = nameController.text.trim();
    String phone = phoneController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (name.isEmpty || phone.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      // CREATE USER IN FIREBASE AUTH
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      String uid = userCredential.user!.uid;

      // STORE USER DATA IN FIRESTORE
      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .set({
        "name": name,
        "phone": phone,
        "email": email,
        "role": role,
        "createdAt": Timestamp.now(),
      });

      setState(() {
        isLoading = false;
      });

      // SUCCESS POPUP DIALOG
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 28,
              ),
              SizedBox(width: 10),
              Text("Success"),
            ],
          ),
          content: const Text(
            "Account created successfully!",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {

                // Close dialog
                Navigator.pop(context);

                // Go back to login page
                Navigator.pop(context);

              },
              child: const Text(
                "OK",
                style: TextStyle(
                  color: Color(0xFF5A189A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );

    }
    on FirebaseAuthException catch (e) {

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Signup Failed")),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFFFF1E6),

      body: SafeArea(
        child: Stack(
          children: [

            // BACK BUTTON
            Positioned(
              top: 10,
              left: 10,
              child: CircleAvatar(
                backgroundColor: const Color(0xFFE0AFA0),
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Color(0xFF5A189A),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),

            Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Container(

                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 15,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5A189A),
                          ),
                        ),

                        const SizedBox(height: 25),

                        buildField(
                          "Full Name",
                          nameController,
                          false,
                        ),

                        const SizedBox(height: 15),

                        buildField(
                          "Phone Number",
                          phoneController,
                          false,
                        ),

                        const SizedBox(height: 15),

                        buildField(
                          "Email",
                          emailController,
                          false,
                        ),

                        const SizedBox(height: 15),

                        buildField(
                          "Password",
                          passwordController,
                          true,
                        ),

                        const SizedBox(height: 15),

                        // ROLE DROPDOWN
                        DropdownButtonFormField<String>(
                          value: role,

                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF3E8FF),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(35),
                              borderSide: BorderSide.none,
                            ),
                          ),

                          items: ["Customer", "Seller"]
                              .map(
                                (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ),
                          )
                              .toList(),

                          onChanged: (value) {
                            setState(() {
                              role = value!;
                            });
                          },
                        ),

                        const SizedBox(height: 30),

                        SizedBox(
                          width: double.infinity,

                          child: ElevatedButton(

                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5A189A),
                              padding: const EdgeInsets.symmetric(
                                vertical: 18,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(35),
                              ),
                            ),

                            onPressed:
                            isLoading ? null : signupUser,

                            child: isLoading
                                ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                                : const Text(
                              "Create Account",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget buildField(
      String hint,
      TextEditingController controller,
      bool obscure,
      ) {

    return TextField(

      controller: controller,

      obscureText: obscure,

      decoration: InputDecoration(

        hintText: hint,

        filled: true,

        fillColor: const Color(0xFFF3E8FF),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(35),
          borderSide: BorderSide.none,
        ),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

      ),
    );
  }

}