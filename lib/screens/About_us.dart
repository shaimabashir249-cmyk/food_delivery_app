import 'package:flutter/material.dart';

import 'package:food_delivry_app/header/header.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const String paragraphText =
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.";

    return Scaffold(
      appBar: Header.headerBar(
        context,
        text: "About Us",
        textColor: const Color(0xff4A4B4D),
        backColor: Colors.white,
        spaceAfter: 16,
        backArrow: true,
        arrowColor: const Color(0xff4A4B4D),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          // تم زيادة الـ vertical padding هنا أيضاً ليعطي مساحة متناسقة
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          children: [
            
            // 👇 هنا أضفنا المسافة العلوية قبل أول نص وسطر
            const SizedBox(height: 40), 

            // الفقرة الأولى
            _buildBulletPointParagraph(paragraphText),
            const SizedBox(height: 25),
            
            // الفقرة الثانية
            _buildBulletPointParagraph(paragraphText),
            const SizedBox(height: 25),
            
            // الفقرة الثالثة
            _buildBulletPointParagraph(paragraphText),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPointParagraph(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6.0, right: 12.0),
          child: Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Color(0xffFF6B00),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xff7C7D7E),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}