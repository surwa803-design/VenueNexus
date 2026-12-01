
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venue_nexses/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

 String admin_email = "admin@gmail.com";
 String password = "12345678";
 String customer_email ="customer@gmail.com"; 
 



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFE6),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          height: 700,
          width: 600,
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    color: Color(0xFF651C32),
                    fontSize: 30,
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "Phone num or email",
                  style: TextStyle(color: Colors.black),
                ),

                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Enter your email",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF651C32),
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "Password",
                  style: TextStyle(color: Colors.black),
                ),

                TextField(
                
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    
                    hintText: "Enter your password",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
  
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF651C32),
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        "Forget Password?",
                        style: TextStyle(
                          color: Color(0xFF651C32),
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {

                    if (emailController.text == admin_email &&
                        passwordController.text == password) {

                      Get.toNamed(AppRoutes.admin_dashboard);

                    } else if ( emailController.text == customer_email &&
                        passwordController.text == password) {

                      Get.toNamed(AppRoutes.customer_dashboard);

                    } else {

                      Get.snackbar(
                        "Login Failed",
                        "Invalid email or password",
                        backgroundColor: const Color(0xFF651C32),
                        colorText: Colors.white,
                      );

                    }

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF651C32),
                    foregroundColor: const Color(0xFFFAF7F2),
                    fixedSize: const Size(550, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Login"),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
