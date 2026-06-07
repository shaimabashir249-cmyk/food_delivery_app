import 'package:flutter/material.dart';
import 'package:food_delivry_app/cart_manager.dart';

import 'package:food_delivry_app/screens/payment_page.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // 1. جلب قائمة المشتريات من مدير السلة
  List<Map<String, dynamic>> get cartItems => CartManager.cartItems;

  // 2. حساب المجموع الفرعي (سعر كل عنصر * كميته)
  double get subTotal =>
      cartItems.fold(0.0, (sum, item) => sum + (item["price"] * item["qty"]));

  // 3. تحديد سعر توصيل ثابت
  final double deliveryCost = 10.0;

  // 4. حساب المجموع الكلي
  double get total => subTotal + deliveryCost;

  // لون التطبيق الرئيسي المأخوذ من تصميمك السابق
  final Color primaryColor = const Color(0xffFF6B00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "My Order",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // بطاقة معلومات المطعم
            _buildRestaurantInfo(),
            const SizedBox(height: 30),

            // قائمة عناصر السلة
            _buildOrderItems(),
            const SizedBox(height: 10),
            const Divider(color: Color(0xFFEEEEEE), thickness: 1.5),

            // تعليمات التوصيل
            _buildDeliveryInstructions(),
            const Divider(color: Color(0xFFEEEEEE), thickness: 1.5),
            const SizedBox(height: 20),

            // ملخص الحساب (المجموع الفرعي والتوصيل)
            _buildSummaryRow("Sub Total", subTotal, isTotal: false),
            const SizedBox(height: 15),
            _buildSummaryRow("Delivery Cost", deliveryCost, isTotal: false),
            const SizedBox(height: 20),
            const Divider(color: Color(0xFFEEEEEE), thickness: 1.5),
            const SizedBox(height: 20),

            // المجموع الكلي
            _buildSummaryRow("Total", total, isTotal: true),
            const SizedBox(height: 40),

            // زر الدفع
            _buildCheckoutButton(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ويدجت لعرض تفاصيل المطعم (يمكنك ربطها ببياناتك لاحقاً)
  Widget _buildRestaurantInfo() {
    return Row(
      children: [
        // استخدام ClipRRect لضبط حواف الصورة (Border Radius)
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            "assets/images/drinks/img1.JPG", // ضع مسار صورة المطعم هنا
            width: 130,
            height: 130,
            fit: BoxFit.cover,
            // placeholder في حال عدم وجود الصورة
            errorBuilder: (context, error, stackTrace) => Container(
              width: 80,
              height: 80,
              color: Colors.grey[300],
              child: const Icon(Icons.fastfood, color: Colors.grey),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Order Food",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: primaryColor, size: 16),
                  const SizedBox(width: 4),
                  const Text(
                    "4.9 ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    "(124 ratings)",
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "Burger • Western Food",
                style: TextStyle(color: Colors.grey[500], fontSize: 13),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.location_on, color: primaryColor, size: 14),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      "No 03, 4th Lane, Newyork",
                      style: TextStyle(color: Colors.grey[500], fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ويدجت لبناء قائمة العناصر بناءً على البيانات القادمة من السلة
  Widget _buildOrderItems() {
    if (cartItems.isEmpty) {
      return const Center(child: Text("Your cart is empty"));
    }

    return ListView.separated(
      shrinkWrap: true, // مهم جداً لمنع خطأ الـ Scroll داخل ScrollView
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cartItems.length,
      separatorBuilder: (context, index) =>
          const Divider(color: Color(0xFFEEEEEE), thickness: 1, height: 30),
      itemBuilder: (context, index) {
        final item = cartItems[index];
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "${item["name"]} x${item["qty"]}",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xff555555), // لون رمادي غامق مطابق للصورة
              ),
            ),
            Text(
              "\$${(item["price"] * item["qty"]).toStringAsFixed(0)}", // السعر الاجمالي للعنصر
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        );
      },
    );
  }

  // ويدجت لتعليمات التوصيل
  Widget _buildDeliveryInstructions() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Delivery Instructions",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          InkWell(
            onTap: () {
              // إضافة كود الملاحظات هنا
            },
            child: Text(
              "+ Add Notes",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت مساعدة لإظهار صفوف ملخص الدفع (قابلة لإعادة الاستخدام)
  Widget _buildSummaryRow(
    String title,
    double amount, {
    required bool isTotal,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            color: isTotal ? Colors.black : const Color(0xff555555),
          ),
        ),
        Text(
          "\$${amount.toStringAsFixed(amount.truncateToDouble() == amount ? 0 : 2)}",
          style: TextStyle(
            fontSize: isTotal ? 24 : 16,
            fontWeight: FontWeight.bold,
            color: isTotal
                ? primaryColor
                : (title == "Delivery Cost" ? primaryColor : Colors.black),
          ),
        ),
      ],
    );
  }

  // زر الدفع النهائي
  Widget _buildCheckoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PaymentDetailsPage()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30), // حواف دائرية للزر
          ),
          elevation: 0,
        ),
        child: const Text(
          "Checkout",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
