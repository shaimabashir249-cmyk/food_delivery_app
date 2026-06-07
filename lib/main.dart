// استدعاء مكتبة Flutter الأساسية لبناء الواجهات
import 'package:flutter/material.dart';

// استدعاء كلاس إدارة السلة (Cart) اللي انت عاملها
import 'package:food_delivry_app/cart_manager.dart';

// استدعاء إعدادات Firebase الخاصة بالمشروع
import 'package:food_delivry_app/firebase_options.dart';

// استدعاء شاشة البداية (أول صفحة تفتح في التطبيق)
import 'package:food_delivry_app/screens/startup_screen.dart';

// استدعاء مكتبة Firebase الأساسية
import 'package:firebase_core/firebase_core.dart';


// الدالة الرئيسية اللي يبدأ منها التطبيق
void main() async  { 
  
  // تضمن إن Flutter جاهز قبل تشغيل أي كود (مهم مع Firebase)
  WidgetsFlutterBinding.ensureInitialized(); 
  
  // تهيئة Firebase وربطه بالتطبيق باستخدام الإعدادات
  await Firebase.initializeApp(  
    options: DefaultFirebaseOptions.currentPlatform, //المنصة الحالية 
  );

  // تحفظ بيانات السلة بعد مانسكر التطبيق
  await CartManager.init();

  // تشغيل التطبيق واستدعاء MyApp
  runApp(const MyApp());
}


// كلاس التطبيق الرئيسي (Stateless يعني ما فيهش تغيير حالة)
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {

    // MaterialApp هو الأساس لأي تطبيق Flutter (تصميم + تنقل)
    return MaterialApp(

      // إخفاء علامة debug اللي تطلع فوق
      debugShowCheckedModeBanner: false,

      // اسم التطبيق (يستخدم في النظام أحياناً)
      title: "Food Delivery application",

      // أول شاشة تفتح عند تشغيل التطبيق
      home: const startPage(),
    );
  }
}