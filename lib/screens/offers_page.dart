import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/header/header.dart';
import 'package:food_delivry_app/screens/food_details_page.dart';

class OffersPage extends StatelessWidget {
  const OffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header.headerBar(
        context,
        text: "Latest Offers",
        textColor: TColor.primary,
        backColor: Colors.white,
        spaceAfter: 16,
      
        arrowColor: TColor.primary,
      ),

      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // وصف العروض وزر الفحص
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Find discounts, Offers special\nmeals and more!",

                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: 150,

                    height: 35,

                    child: ElevatedButton(
                      onPressed: () {},

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffFF6B00),

                        shape: StadiumBorder(),
                      ),

                      child: const Text(
                        "Check Offers",

                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // قائمة العروض من Firestore
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                // سنعرض الأطعمة التي تملك تقييماً عالياً أو كل الأطعمة كعروض
                stream: FirebaseFirestore.instance
                    .collection('foods')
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
                    return const Center(child: Text("No Offers Available"));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),

                    itemCount: snapshot.data!.docs.length,

                    itemBuilder: (context, index) {
                      var data =
                          snapshot.data!.docs[index].data()
                              as Map<String, dynamic>;

                      return _buildOfferCard(context, data);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // بناء بطاقة العرض (Offer Card)

  Widget _buildOfferCard(BuildContext context, Map<String, dynamic> data) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (_) => FoodDetailsPage(
              name: data['name'] ?? "",

              image: data['image'] ?? "",

              rate: data['rate'] ?? "0.0",

              price: data['price'] ?? "",
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),

        width: double.infinity,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // الصورة الكبيرة
            Container(
              height: 300,

              width: double.infinity,

              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(data['image']) as ImageProvider,

                  fit: BoxFit.cover,
                ),
              ),
            ),

            // تفاصيل العرض تحت الصورة
            Padding(
              padding: const EdgeInsets.all(12.0),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    data['name'] ?? "Special Meal",

                    style: const TextStyle(
                      fontSize: 18,

                      fontWeight: FontWeight.bold,

                      color: Color(0xff4A4B4D),
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,

                        color: Color(0xffFF6B00),

                        size: 16,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        data['rate'] ?? "4.9",

                        style: const TextStyle(
                          color: Color(0xffFF6B00),

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 5),

                      Text(
                        "(124 ratings) Café - ${data['category'] ?? 'Food'}",

                        style: const TextStyle(
                          color: Colors.grey,

                          fontSize: 13,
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
