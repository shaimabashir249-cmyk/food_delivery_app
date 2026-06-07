import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthHelper {

  // ================= SNACKBAR ================= // الرسالة في حالة الخطأ
  static void showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 149, 149, 148),
        behavior: SnackBarBehavior.floating, // تطلع من الاسفل
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40.0),
        ),
        margin: const EdgeInsets.all(20.0),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ================= NAVIGATION =================
  static void goTo(BuildContext context, Widget page) { // صفحة جديدة فوق القديمة
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  static void goToReplace(BuildContext context, Widget page) { // يبد الصفحة الحالية بوحدة جديدة
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  // ================= RESET PASSWORD =================
  static Future<void> resetPassword(  BuildContext context, String email,) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email.trim(),
      );

      showSnack(context, "Password reset email sent");
    } on FirebaseAuthException catch (e) {
      String msg = "Error";

      if (e.code == 'user-not-found') msg = "Account not found";
      if (e.code == 'invalid-email') msg = "Invalid email";

      showSnack(context, msg);
    }
  }

  // ================= LOGOUT =================
  static Future<void> logout(BuildContext context, Widget page) async {
    await FirebaseAuth.instance.signOut();
    goToReplace(context, page);
  }
}