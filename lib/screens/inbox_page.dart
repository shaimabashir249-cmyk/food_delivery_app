import 'package:flutter/material.dart';

import 'package:food_delivry_app/header/header.dart';

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> inboxItems = List.generate(
      6,
      (index) => {
        "title": "MealMonkey Promotions",
        "description": "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do",
        "date": "6th July",
      },
    );

    return Scaffold(
      appBar: Header.headerBar(
        context,
        text: "Inbox",
        textColor: const Color(0xff4A4B4D),
        backColor: Colors.white,
        spaceAfter: 0, 
        backArrow: true,
        arrowColor: const Color(0xff4A4B4D),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView.separated(
          itemCount: inboxItems.length,
          // 👇 هنا تم ضبط المسافة العلوية (top: 20) قبل أول سطر كلام
          padding: const EdgeInsets.only(top: 20, bottom: 20),
          separatorBuilder: (context, index) => const Divider(
            color: Color(0xffF2F2F2),
            height: 1,
            thickness: 1,
          ),
          itemBuilder: (context, index) {
            final item = inboxItems[index];
            return _buildInboxTile(
              title: item["title"]!,
              description: item["description"]!,
              date: item["date"]!,
            );
          },
        ),
      ),
    );
  }

  Widget _buildInboxTile({
    required String title,
    required String description,
    required String date,
  }) {
    return Padding(
      // تم تعديل الـ padding الداخلي ليكون متناسقاً مع المسافة العلوية الجديدة
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6.0, right: 12.0),
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xffFF6B00),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff4A4B4D),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xffA0A0A0),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                date,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xffA0A0A0),
                ),
              ),
              const SizedBox(height: 15),
              const Icon(
                Icons.star_border,
                color: Color(0xffFF6B00),
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}