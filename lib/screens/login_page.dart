import 'package:flutter/material.dart';
import 'package:my_app/screens/home_page.dart';
import '../utils/styles.dart';
import '../components/custom_label.dart';
import '../components/custom_textfield.dart';
import '../components/password_field.dart';
import '../components/social_login_button.dart';
import '../components/or_divider.dart';
import 'signup_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: loginBackground),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                const Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 42.74,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F3C5F),
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(fontSize: 16),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Color(0xFF0050EC),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const CustomLabel(text: "Email"),
                const SizedBox(height: 6),
                const CustomTextField(hintText: "name@gmail.com"),
                const SizedBox(height: 20),
                const CustomLabel(text: "Password"),
                const SizedBox(height: 6),
                const CustomPasswordField(),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Checkbox(value: false, onChanged: (_) {}),
                    const Text("Remember me"),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Color(0xFF0050EC),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: darkBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Log In",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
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
