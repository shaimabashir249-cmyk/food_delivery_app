import 'package:flutter/material.dart';
import 'package:food_delivry_app/cart_manager.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/screens/footer/footer.dart';

class PaymentDetailsPage extends StatelessWidget {
  const PaymentDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    double sub = CartManager.cartItems.fold(
      0.0,
      (s, i) => s + (i["price"] * i["qty"]),
    );

    // ودجت مختصرة لإنشاء أسطر الفاتورة مع دعم الأيقونات
    Widget itemRow(
      String title,
      String val, {
      IconData? icon,
      bool isTotal = false,
    }) => ListTile(
      leading: icon != null
          ? Icon(icon, color: isTotal ? TColor.primary : Colors.grey[600])
          : null,
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: Text(
        val,
        style: TextStyle(
          color: isTotal ? TColor.primary : null,
          fontSize: isTotal ? 18 : null,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Payment Details",
          style: TextStyle(color: TColor.primary, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: TColor.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // البطاقة الأولى: تفاصيل الدفع عند الاستلام
          Card(
            elevation: 2, // <--- السطر المطلوب لإضافة الظل
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xFFFFF3E0),
                    child: Icon(
                      Icons.delivery_dining_outlined,
                      size: 38,
                      color: TColor.primary,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Cash on Delivery",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Pay Upon Receipt",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: TColor.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // البطاقة الثانية: تفاصيل الفاتورة مع الأيقونات المضافة
          Card(
            elevation: 2, // <--- السطر المطلوب لإضافة الظل
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  itemRow(
                    "Subtotal",
                    "${sub.toStringAsFixed(2)} LYD",
                    icon: Icons.receipt_long_outlined,
                  ),
                  itemRow(
                    "Delivery Fee",
                    "10.00 LYD",
                    icon: Icons.local_shipping_outlined,
                  ),
                  const Divider(),
                  itemRow(
                    "Total Amount",
                    "${(sub + 10).toStringAsFixed(2)} LYD",
                    icon: Icons.payments_outlined,
                    isTotal: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: TColor.primary,
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () => showDialog(
              context: context,
              builder: (c) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.wallet, size: 80, color: TColor.primary),
                    const Text(
                      "Thank You!",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: TColor.primary,
                        minimumSize: const Size(double.infinity, 45),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const footerPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Back To Home",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: const Text(
              "Confirm Cash on Delivery",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
