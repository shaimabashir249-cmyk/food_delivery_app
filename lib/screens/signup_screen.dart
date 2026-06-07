import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_delivry_app/auth_helper.dart';
import 'package:food_delivry_app/auth_service.dart';
import 'package:food_delivry_app/auth_widgets.dart';

import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/screens/info_slide_screen.dart';
import 'package:food_delivry_app/screens/login_screen.dart';

class signupPage extends StatefulWidget {
  const signupPage({super.key});

  @override
  State<signupPage> createState() => _signupPageState();
}

class _signupPageState extends State<signupPage> {
  bool _obscureText = true;
  bool _obscureText2 = true;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();


  final AuthService _auth = AuthService();

  Future<void> signUp() async {
    if (passwordController.text != confirmPasswordController.text) {
      AuthHelper.showSnack(context, "Passwords do not match");
      return;
    }

    try {
      await _auth.signUp(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      AuthHelper.goToReplace(context, const sliderPage());
    } on FirebaseAuthException catch (e) {
      AuthHelper.showSnack(context, e.message ?? "Error");
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final user = await _auth.googleSignIn();
      if (user == null) return;

      AuthHelper.goToReplace(context, const sliderPage());
    } catch (e) {
      AuthHelper.showSnack(context, "Google Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset("assets/images/login_logo.PNG", height: 180.0),

                const SizedBox(height: 10),
                const Text(
                  "Create Account",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
                ),

                Text(
                  "Create your account and enjoy our fast services",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.0,
                    color: TColor.secondaryText,
                  ),
                ),

                const SizedBox(height: 20),

                AuthUIComponents.textField(

                  controller: nameController,
                  label: "Full Name",
                  icon: Icons.person,
                ),

                const SizedBox(height: 10),

                AuthUIComponents.textField(
                  controller: emailController,
                  label: "Email",
                  hint: "person@gmail.com",
                  icon: Icons.email,
                ),

                const SizedBox(height: 10),

                AuthUIComponents.textField(
                  controller: passwordController,
                  label: "Password",
                  icon: Icons.lock,
                  obscureText: _obscureText,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _obscureText = !_obscureText),
                  ),
                ),

                const SizedBox(height: 10),

                AuthUIComponents.textField(
                  controller: confirmPasswordController,
                  label: "Confirm Password",
                  icon: Icons.lock,
                  obscureText: _obscureText2,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText2 ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _obscureText2 = !_obscureText2),
                  ),
                ),

                const SizedBox(height: 20),

                AuthUIComponents.primaryButton(
                  text: "Create Account",
                  onPressed: signUp,
                  color: TColor.primary,
                ),

                const SizedBox(height: 10),
                AuthUIComponents.orDivider(),

                AuthUIComponents.googleButton(
                  text: "Sign in with Google",
                  iconPath: "assets/icons/google_icon.PNG",
                  textColor: TColor.primary,
                  onPressed: signInWithGoogle,
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?"),
                    TextButton(
                      onPressed: () {
                        AuthHelper.goTo(context, const loginPage());
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(color: TColor.primary),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
