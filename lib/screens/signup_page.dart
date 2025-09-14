import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../utils/styles.dart';
import '../components/custom_label.dart';
import '../components/custom_textfield.dart';
import '../components/password_field.dart';
import '../components/social_login_button.dart';
import '../components/or_divider.dart';
import 'login_page.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: loginBackground),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 1),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                  ),
                ),
                const Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F3C5F),
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Create an account to continue!',
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
                const SizedBox(height: 30),
                const CustomLabel(text: "Full Name"),
                const SizedBox(height: 6),
                const CustomTextField(hintText: "Enter your name"),
                const SizedBox(height: 20),
                const CustomLabel(text: "Email"),
                const SizedBox(height: 6),
                const CustomTextField(hintText: "name@gmail.com"),
                const SizedBox(height: 20),
                const CustomLabel(text: "Phone Number"),
                IntlPhoneField(
                  decoration: InputDecoration(
                    hintText: 'Enter phone number',
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 18,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  initialCountryCode: 'IN',
                  onChanged: (phone) {
                    // print(phone.completeNumber);
                  },
                ),
                const SizedBox(height: 10),
                const CustomLabel(text: "Set Password"),
                const SizedBox(height: 6),
                const CustomPasswordField(),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F3C5F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Register",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     const Text("Already have an account? "),
                //     TextButton(
                //       onPressed: () {
                //         Navigator.pushReplacement(
                //           context,
                //           MaterialPageRoute(
                //             builder: (context) => const LoginPage(),
                //           ),
                //         );
                //       },
                //       child: const Text(
                //         "Login",
                //         style: TextStyle(
                //           color: Color(0xFF0050EC),
                //           fontWeight: FontWeight.w600,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1.4, // 140%
                        letterSpacing: -0.01, // -1%
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                          letterSpacing: -0.01,
                          color: Color(0xFF0050EC), // your custom blue
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                const OrDivider(),
                const SizedBox(height: 20),
                SocialButton(
                  label: "Continue with Google",
                  imagePath: "assets/google.png",
                  onPressed: () {},
                ),
                const SizedBox(height: 18),
                SocialButton(
                  label: "Continue with Facebook",
                  imagePath: "assets/facebook.png",
                  onPressed: () {},
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
