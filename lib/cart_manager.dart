import 'dart:convert'; //   تحول البيانات لست وماب لنص josn
import 'package:shared_preferences/shared_preferences.dart'; // تخزن البيانات داخل الجهاز

class CartManager {
  static List<Map<String, dynamic>> cartItems = []; // نخزن فيها البيانات

  static const String _storageKey =
      'my_cart_key'; //   اسم المفتاح اللي بنخزن فيه
  static SharedPreferences? _prefs; //  ملف فالهاتف يخزن بيانات الكارت

  // 1. دالة تهيئة وقراءة البيانات عند تشغيل التطبيق لأول مرة
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance(); // يفتح الملف
    final String? cachedData = _prefs!.getString(_storageKey); // يقرا البيانات

    if (cachedData != null) {
      final List<dynamic> decodedList = jsonDecode(cachedData,); // يحولها من جيسون الموجودة في الملف لليست
      cartItems = decodedList.map((item) => Map<String, dynamic>.from(item)).toList();
    }
  }

  // 2. دالة الحفظ التي سنستدعيها عند تعديل أي عنصر (زيادة، نقصان، حذف)
  static Future<void> save() async {
    _prefs ??=
        await SharedPreferences.getInstance(); //  لو الملف مش مفتوح افتحه
    final String encodedData = jsonEncode(cartItems); // يحول من ليست لجيسون
    await _prefs!.setString(_storageKey, encodedData); // يخزن البيانات
  }

  // 3. دالة الإضافة (تم تعديلها لتنادي دالة الحفظ تلقائياً)
  static void addToCart({
    required String name,
    required String image,
    required double price,
    required int qty,
  }) {
    int index = cartItems.indexWhere(
      (item) => item["name"] == name,
    ); // هل موجود في الكارت؟ البحت عن المنتج

    if (index != -1) {
      cartItems[index]["qty"] += qty; // لو موجودة يضيف كمية بس
    } else {
      cartItems.add({"name": name, "image": image, "price": price, "qty": qty});
    }
    save(); // حفظ السلة فوراً في ذاكرة الجهاز
  }

  // CartManager لإدارة التفاعلات عالمياً
  static Set<String> favoriteItems = {};
  static void toggleFavorite(String name) => favoriteItems.contains(name)
      ? favoriteItems.remove(name)
      : favoriteItems.add(name);
}
