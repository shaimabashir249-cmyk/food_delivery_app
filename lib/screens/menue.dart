import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/header/header.dart';
import 'package:food_delivry_app/screens/foods_list_page.dart.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  // دالة جلب العدد (تم إبقاؤها هنا وتعمل بشكل صحيح)
  Future<int> getFoodCountByCategory(String categoryName) async {
    try {
      AggregateQuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('foods')
          .where('category', isEqualTo: categoryName)
          .count()
          .get();

      return snapshot.count ?? 0;
    } catch (e) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) { // تم إزالة async و Future
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Header.headerBar(
        context,
        text: "Menu",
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
            // 2. قائمة العناصر القابلة للتمرير
            Positioned.fill(
              top: 50,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 23,
                ),
                child: Column(
                  children: [
                    MenuCard(
                      image: "assets/images/meal/img4.JPG",
                      title: "Meals",
                      itemsFuture: getFoodCountByCategory("Meals"), // نمرر الـ Future بدون await
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      image: "assets/images/pizza/img1.JPG",
                      title: "Pizza",
                      itemsFuture: getFoodCountByCategory("Pizza"),
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      image: "assets/images/burger/img3.JPG",
                      title: "Burger",
                      itemsFuture: getFoodCountByCategory("Burger"),
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      image: "assets/images/chicken/img1.JPG",
                      title: "Chicken",
                      itemsFuture: getFoodCountByCategory("Chicken"),
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      image: "assets/images/drinks/img2.JPG",
                      title: "Drinks",
                      itemsFuture: getFoodCountByCategory("Drinks"),
                    ),
                    const SizedBox(height: 10),
                    MenuCard(
                      image: "assets/images/pancake/img5.JPG",
                      title: "Pancake",
                      itemsFuture: getFoodCountByCategory("Pancake"),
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
  final String image;
  final String title;
  final Future<int> itemsFuture; // تم تغيير النوع هنا ليستقبل Future

  const MenuCard({
    super.key,
    required this.image,
    required this.title,
    required this.itemsFuture,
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
                padding: const EdgeInsets.only(left: 50, top: 15, right: 45),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    
                    // هنا التعديل: استخدام FutureBuilder لعرض العدد عند اكتمال الجلب
                    FutureBuilder<int>(
                      future: itemsFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Text(
                            "Loading...",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          );
                        }
                        
                        final count = snapshot.data ?? 0;
                        return Text(
                          "$count Items",
                          style: const TextStyle(
                            color: Color.fromARGB(255, 248, 122, 4),
                            fontSize: 14,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          // صورة الوجبة المصغرة
          Positioned(
            left: 25,
            top: 7,
            child: Container(
              height: 75,
              width: 75,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Color.fromARGB(255, 124, 124, 124),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // زر السهم العائم
          Positioned(
            right: 5,
            top: 12,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FoodsListPage(categoryName: title),
                  ),
                );
              },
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