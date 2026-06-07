import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/header/header.dart';
import 'package:food_delivry_app/screens/food_details_page.dart';
import 'package:food_delivry_app/screens/foods_list_page.dart.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // الفئة الافتراضية عند فتح التطبيق
  String selectedCategory = "Meals";

  // خريطة لربط اسم الفئة القادم من فايربيز بالأيقونة المناسبة
  final Map<String, IconData> categoryIcons = {
    "Meals": Icons.lunch_dining,
    "Pizza": Icons.local_pizza,
    "Burger": Icons.fastfood,
    "Chicken": Icons.kebab_dining,
    "Drinks": Icons.local_drink,
    "Pancake": Icons.coffee,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header.headerBar(
        context,
        text:
            "Hello, ${FirebaseAuth.instance.currentUser?.displayName ?? "User"}! 👋",
        textColor: Colors.white,
        backColor: Color(0xffFF6B00),
      ),
      backgroundColor: const Color(0xffF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.only(
                      top: 0,
                      left: 10,
                      right: 10,
                      bottom: 150,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xffFF6B00),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(100),
                      ),
                    ),
                 
                  ),

                  // BANNER
                  Container(
                    margin: const EdgeInsets.only(
                      top: 30.0,
                      right: 10.0,
                      left: 10.0,
                    ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xff1E2530),
                      borderRadius: BorderRadius.circular(25),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/img1.PNG"),
                        fit: BoxFit.cover,
                        alignment: Alignment.centerRight,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "ENJOY YOUR",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "FAVORITE\nMEALS",
                            style: TextStyle(
                              color: Color(0xffFF6B00),
                              fontSize: 27,
                              height: 1,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Fast delivery at\nyour doorstep",
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                          const SizedBox(height: 15),
                          SizedBox(
                            width: 150.0,
                            height: 30.0,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    // إذا أردت عرض كل الأطعمة، اترك categoryName فارغاً
                                    // وإذا أردت عرض أطعمة الفئة المحددة حالياً مرر: categoryName: selectedCategory
                                    builder: (context) => const FoodsListPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: TColor.primary,
                              ),
                              child: const Row(
                                children: [
                                  Text(
                                    "Order Now",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // TITLE
              titleRow("Popular Categories"),

              const SizedBox(height: 18),

              // CATEGORIES FROM FIRESTORE
              SizedBox(
                height: 110,
                child: StreamBuilder<QuerySnapshot>( // تعطي تحديث لما نضيف صنف
                  stream: FirebaseFirestore.instance
                      .collection('categories')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) { // تحمل قاعد
                      return const Center(
                        child: CircularProgressIndicator( //تطلع علامة تحميل
                          color: Color(0xffFF6B00),
                        ),
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) { // لو مفيش بيانات
                      return const Center(child: Text("No categories found"));
                    }

                    return ListView.builder( // لو فيها بيانات
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      itemCount: snapshot.data!.docs.length,//  عدد البيانات
                      itemBuilder: (context, index) {
                        var doc = snapshot.data!.docs[index];
                        String catName = doc['name'];
                        // إعطاء أيقونة افتراضية في حال لم تكن الفئة موجودة في الخريطة
                        IconData icon =
                            categoryIcons[catName] ?? Icons.restaurant;

                        return category(icon, catName);
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 28),

              // POPULAR NOW
              titleRow("Popular Now"),

              const SizedBox(height: 18),

              // FOODS FROM FIRESTORE BASED ON SELECTED CATEGORY
              SizedBox(
                height: 200,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('foods')
                      .where('category', isEqualTo: selectedCategory) // يجيب الماكلة حسب الفئة
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xffFF6B00),
                        ),
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(
                        child: Text("No items in this category"),
                      );
                    }

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        var itemData =
                            snapshot.data!.docs[index].data()
                                as Map<String, dynamic>;

                        return Padding(
                          padding: const EdgeInsets.only(right: 12, bottom: 2),
                          child: SizedBox(
                            width: 180,
                            child: foodCard(
                              itemData["name"] ?? "Unknown",
                              itemData["image"] ?? "",
                              itemData["rate"] ?? "0.0",
                              itemData["price"] ?? "\$0.0",
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget titleRow(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          TextButton(
            onPressed: () {
              // إضافة التوجيه هنا
              Navigator.push(
                context,
                MaterialPageRoute(
                  // إذا أردت عرض كل الأطعمة، اترك categoryName فارغاً
                  // وإذا أردت عرض أطعمة الفئة المحددة حالياً مرر: categoryName: selectedCategory
                  builder: (context) => const FoodsListPage(),
                ),
              );
            },
            child: const Text(
              "See all",
              style: TextStyle(
                color: Color(0xffFF6B00),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget category(IconData icon, String title) {
    final isSelected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 27),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xffFF6B00) : Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Color.fromARGB(255, 124, 124, 124),
                  ),
                ],
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : const Color(0xffFF6B00),
                size: 30,
              ),
            ),
            const SizedBox(height: 6),
            Text(title),
          ],
        ),
      ),
    );
  }

  Widget foodCard(String name, String image, String rate, String price) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FoodDetailsPage(
              name: name,
              image: image,
              rate: rate,
              price: price,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(blurRadius: 8, color: Color.fromARGB(255, 124, 124, 124)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect( // يقص الصورة متطلعش برا
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              // تعديل بسيط لدعم الصور من الروابط (Firebase Storage) والصور المحلية
              child:  Image.asset(
                      image,
                      height: 125,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // صورة احتياطية في حال الخطأ
                  
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,// يجي سطر واحد 
                    overflow: TextOverflow.ellipsis, // يعرض نقاط لباقي الكلمة
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 18),
                      const SizedBox(width: 4),
                      Text(rate, style: const TextStyle(fontSize: 13)),
                      const Spacer(),
                      Text(
                        price,
                        style: const TextStyle(
                          color: Color(0xffFF6B00),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
