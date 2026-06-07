import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_delivry_app/auth_helper.dart';
import 'package:food_delivry_app/auth_service.dart';
import 'package:food_delivry_app/auth_widgets.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/screens/admin/admin.dart';
import 'package:food_delivry_app/screens/footer/footer.dart';
import 'package:food_delivry_app/screens/signup_screen.dart';
// تذكر استيراد صفحة الأدمن الخاصة بك هنا
// import 'package:food_delivery_app/screens/admin/admin_page.dart'; 

class loginPage extends StatefulWidget {
  const loginPage({super.key});

  @override
  State<loginPage> createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  bool _obscureText = true;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService _auth = AuthService();

  // تصفح وتوجيه المستخدم بناءً على صلاحياته
  void _handleRoutingAfterLogin() {
    final user = FirebaseAuth.instance.currentUser;
    
    if (user != null && user.email == 'admin@gmail.com') {
      // إذا كان الحساب هو الأدمن، وجهه لصفحة التحكم (استبدل AdminPage باسم كلاس صفحة الأدمن لديك)
      // تم استخدام goToReplace لمنعه من العودة لصفحة تسجيل الدخول بزر الخلف screen back
      AuthHelper.goToReplace(context, const AdminPage()); 
    } else {
      // للمستخدمين العاديين
      AuthHelper.goToReplace(context, const footerPage());
    }
  }

  Future<void> loginUser() async {
    try {
      await _auth.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // استدعاء دالة التوجيه الذكية
      _handleRoutingAfterLogin();
      
    } on FirebaseAuthException catch (e) {
      String message = "";

      if (e.code == 'user-not-found') {
        message = "Account not found";
      } else if (e.code == 'wrong-password') {
        message = "Wrong password";
      } else if (e.code == 'invalid-email') {
        message = "Invalid email";
      } else if (e.code == 'invalid-credential') {
        message = "Invalid email or password";
      } else if (e.code == 'too-many-requests') {
        message = "Too many attempts, try later";
      } else {
        message = "Login failed";
      }

      AuthHelper.showSnack(context, message);
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final user = await _auth.googleSignIn();
      if (user == null) return;

      // استدعاء دالة التوجيه هنا أيضاً كخطوة أمان إضافية
      _handleRoutingAfterLogin();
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

                const SizedBox(height: 30),

                AuthUIComponents.textField(
                  controller: emailController,
                  label: "Email",
                  hint: "person@gmail.com",
                  icon: Icons.person,
                ),

                const SizedBox(height: 20),

                AuthUIComponents.textField(
                  controller: passwordController,
                  label: "Password",
                  icon: Icons.lock,
                  obscureText: _obscureText,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _obscureText = !_obscureText),
                  ),
                ),

                const SizedBox(height: 10),

                TextButton(
                  onPressed: () async {
                    if (emailController.text.trim().isEmpty) {
                      AuthHelper.showSnack(context, "Enter email first");
                      return;
                    }

                    await FirebaseAuth.instance.sendPasswordResetEmail(
                      email: emailController.text.trim(),
                    );
                  },
                  child: const Text("Forgot password?"),
                ),

                const SizedBox(height: 20),

                AuthUIComponents.primaryButton(
                  text: "Login",
                  color: TColor.primary,
                  onPressed: loginUser,
                ),

                const SizedBox(height: 20),
                AuthUIComponents.orDivider(),
                const SizedBox(height: 20),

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
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        AuthHelper.goTo(context, const signupPage());
                      },
                      child: Text(
                        "Create account",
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

