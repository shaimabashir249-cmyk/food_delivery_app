import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:food_delivry_app/header/header.dart';
import 'package:food_delivry_app/screens/food_details_page.dart';

class FoodsListPage extends StatelessWidget {
  // جعلنا المتغير اختيارياً، إذا كان null نعرض كل الأطعمة، وإذا كان يحتوي على نص نعرض أطعمة الفئة فقط
  final String? categoryName;

  const FoodsListPage({super.key, this.categoryName});

  @override
  Widget build(BuildContext context) {
    // تحديد الاستعلام (Query) بناءً على ما إذا تم تمرير فئة أم لا
    Query query = FirebaseFirestore.instance.collection('foods');
    if (categoryName != null && categoryName!.isNotEmpty) {
      query = query.where('category', isEqualTo: categoryName);
    }

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: Header.headerBar(
        context,
        text: categoryName ?? "All Foods", // العنوان يتغير حسب السياق
        textColor: Colors.white,
        backColor: const Color(0xffFF6B00),
        backArrow: true ,
      ),
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot>(
          stream: query.snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xffFF6B00)),
              );
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(
                child: Text(
                  categoryName != null 
                      ? "No foods available in $categoryName" 
                      : "No foods available",
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),
              );
            }

            // عرض الأطعمة في شبكة (Grid)
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // عنصرين في كل صف
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75, // نسبة الطول للعرض لتناسب الصورة والنص
              ),
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                var itemData = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                return _buildFoodCard(context, itemData);
              },
            );
          },
        ),
      ),
    );
  }

  // دالة بناء كرت الطعام (نفس تصميمك مع تعديلات بسيطة ليتناسب مع الـ Grid)
  Widget _buildFoodCard(BuildContext context, Map<String, dynamic> itemData) {
    String name = itemData["name"] ?? "Unknown";
    String image = itemData["image"] ?? "";
    String rate = itemData["rate"] ?? "0.0";
    String price = itemData["price"] ?? "\$0.0";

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
            BoxShadow(blurRadius: 8, color: Color.fromARGB(30, 0, 0, 0)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child  : Image.asset(
                        image,
                        width: double.infinity,
                        fit: BoxFit.cover,
                  
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                      const SizedBox(width: 4),
                      Text(rate, style: const TextStyle(fontSize: 12)),
                      const Spacer(),
                      Text(
                        price,
                        style: const TextStyle(
                          color: Color(0xffFF6B00),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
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