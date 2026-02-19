import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../utils/app_snackbar.dart';

class RegisterScreen extends StatelessWidget {
  final AuthController authController = Get.find();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.indigo, Colors.blueAccent]),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(Icons.person_add, size: 60, color: Colors.deepPurple),
                  SizedBox(height: 15),
                  Text(
                    "Create Account",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  buildField(emailController, "Email", Icons.email, false),
                  SizedBox(height: 15),
                  buildField(passwordController, "Password", Icons.lock, true),
                  SizedBox(height: 15),
                  buildField(
                    confirmPasswordController,
                    "Confirm Password",
                    Icons.lock_outline,
                    true,
                  ),
                  SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        String email = emailController.text.trim();
                        String password = passwordController.text.trim();
                        String confirmPassword = confirmPasswordController.text
                            .trim();
                        if (email.isEmpty ||
                            password.isEmpty ||
                            confirmPassword.isEmpty) {
                          AppSnackbar.validation("All fields are required");
                          return;
                        }
                        if (!GetUtils.isEmail(email)) {
                          AppSnackbar.validation("Enter valid email");
                          return;
                        }
                        if (password.length < 6) {
                          AppSnackbar.validation(
                            "Password must be at least 6 characters",
                          );
                          return;
                        }
                        if (password != confirmPassword) {
                          AppSnackbar.validation("Passwords do not match");
                          return;
                        }
                        authController.register(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );
                      },
                      child: Text("Register"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField(
    TextEditingController controller,
    String label,
    IconData icon,
    bool obscure,
  ) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
