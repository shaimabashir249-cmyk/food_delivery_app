import 'package:flutter/material.dart';

class AuthUIComponents {

  // ================= TEXT FIELD =================
  static Widget textField({
    required TextEditingController controller,
    required String label,
    String? hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
      ),
    );
  }

  // ================= PRIMARY BUTTON =================
  static Widget primaryButton({
    required String text,
    required VoidCallback onPressed,
    Color? color,
    Color textColor = Colors.white,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ================= GOOGLE BUTTON =================
  static Widget googleButton({
    required VoidCallback onPressed,
    required String text,
    required String iconPath,
    Color? textColor,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              color: textColor ?? Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 15),
          Image.asset(
            iconPath,
            width: 30,
            height: 30,
          ),
        ],
      ),
    );
  }

  // ================= OR DIVIDER =================
  static Widget orDivider() {
    return const Text(
      "________________ OR ________________",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16),
    );
  }
}