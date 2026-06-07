import 'package:flutter/material.dart';

import 'package:food_delivry_app/screens/Cart_page.dart';

class Header {
  static AppBar headerBar(
    BuildContext context, {
    required String text,
    required Color textColor,
    required Color backColor,
    bool showCart = true,
    
    double spaceBefore = 16.0,
    double spaceAfter = 0.0,
    bool backArrow = false, 
    Color arrowColor=Colors.white,
  }) {
    return AppBar(
      // 1️⃣ التحكم بالمسافة قبل النص (افتراضياً تكون 16، يمكنك تقليلها أو زيادتها)
    titleSpacing: spaceBefore, // ضع 0.0 إذا كنت تريد النص ملتصقاً تماماً بالحافة اليسرى

      title: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 25.0,
          fontWeight: FontWeight.bold,
        ),
      ),

      // لجعل النص يبدأ من اليسار مثل الـ Row تماماً (لأن iOS يجعله في المنتصف افتراضياً)
      centerTitle: false,

      // ⬇️ هذا السطر يمنع فلاتر من إظهار سهم الرجوع تلقائياً
      automaticallyImplyLeading: backArrow,
      // 💡 هذا السطر هو المسؤول عن تغيير لون سهم الرجوع التلقائي
    iconTheme: IconThemeData(color: arrowColor),
 
      // لإزالة الخلفية الافتراضية والظل ليصبح شفافاً مثل الـ Row
      backgroundColor: backColor,
      scrolledUnderElevation: 0, // يمنع تغيير الارتفاع واللون عند التمرير
      surfaceTintColor: Colors.transparent, // يمنع ظهور اللون الرمادي التلقائي
   
          
      // الأزرار التي تظهر في جهة اليمين (تحل محل الطرف الأيمن من الـ Row)
      actions: [
        // 2️⃣ نستخدم الشرط هنا: إذا كان showCart يساوي true سيتم عرض أيقونة السلة
        if (showCart) 
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart, size: 40.0, color: textColor),
          ),
          
        // المسافة بعد السلة (أو بعد الحافة إذا كانت السلة مخفية)
        SizedBox(width: spaceAfter), 
      ],
    );
  }
}