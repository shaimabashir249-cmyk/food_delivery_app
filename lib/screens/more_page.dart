import 'package:flutter/material.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/header/header.dart';

import 'package:food_delivry_app/screens/About_us.dart';
import 'package:food_delivry_app/screens/checkout_page.dart';
import 'package:food_delivry_app/screens/inbox_page.dart';
import 'package:food_delivry_app/screens/payment_page.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Header.headerBar(
        context,
        text: "More",
        textColor: TColor.primary,
        backColor: Colors.transparent,
        spaceBefore: 30.0,
        spaceAfter: 20.0,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // 1. الخلفية البرتقالية الجانبية الثابتة
            Positioned(
              left: 0,
              top: 45,
              bottom: 10,
              child: Container(
                width: 115,
                decoration: const BoxDecoration(
                  color: Color(0xffFF6600),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(60),
                    bottomRight: Radius.circular(60),
                  ),
                ),
              ),
            ),

            // 2. قائمة العناصر القابلة للتمرير بالكامل فوق الخلفية
            Positioned.fill(
              top: 150,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 23,
                ),
                child: Column(
                  children: [
                    MenuCard(
                      icon: Icons.monetization_on_outlined,
                      title: "Payment Details",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PaymentDetailsPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      icon: Icons.shopping_bag_outlined,
                      title: "My Orders",
                      onTap: () {
                        // انتقل إلى صفحة الطلبات هنا مستقبلاً
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CheckoutPage(),
                          ),
                        );
                      },
                    ),
                 
                  
                    const SizedBox(height: 10),
                    MenuCard(
                      icon: Icons.mail_outline_rounded,
                      title: "Inbox",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const InboxPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      icon: Icons.info_outline_rounded,
                      title: "About Us",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutUsPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;

  final VoidCallback
  onTap; // تمرير حدث الضغط يجعل الوجيدة قابلة لإعادة الاستخدام بصورة مثالية

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,

  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // البطاقة البيضاء الخلفية
          Positioned(
            left: 70,
            right: 25,
            top: 10,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Color.fromARGB(255, 124, 124, 124),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 50, top: 22, right: 45),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
             
                  ],
                ),
              ),
            ),
          ),

          // الدائرة الرمادية وبداخلها الأيقونة
          Positioned(
            left: 25,
            top: 7,
            child: Container(
              height: 75,
              width: 75,
              decoration: BoxDecoration(
                color: const Color(0xFFD8D8D8),
                borderRadius: BorderRadius.circular(50),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Color.fromARGB(255, 124, 124, 124),
                  ),
                ],
              ),
              child: Icon(icon, color: const Color(0xFF4A4B4D), size: 30),
            ),
          ),

          // زر السهم العائم
          Positioned(
            right: 5,
            top: 20,
            child: TextButton(
              onPressed: onTap,
              style: TextButton.styleFrom(
                padding:
                    EdgeInsets.zero, // لإزالة المساحات الزائدة داخل الدائرة
              ),
              child: Container(
                height: 48,
                width: 48,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 8,
                      color: Color.fromARGB(255, 124, 124, 124),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Color(0xffFF6600),
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
