import 'package:flutter/material.dart';
import 'package:food_delivry_app/cart_manager.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/screens/checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  var l = CartManager.cartItems;
  double get t => l.fold(0.0, (s, i) => s + i["price"] * i["qty"]);

  @override
  Widget build(BuildContext c) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/backgrouncart.JPG"), // ضع مسار صورتك هنا
          fit: BoxFit.cover,
        ),
      ),
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // زر الرجوع
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              child: IconButton(                                 //////////////////////
                onPressed: () => Navigator.pop(c),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Color(0xffFF6B00),
                ),
              ),
            ),
            const SizedBox(height: 50),
            // العنوان
            const Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "My ",
                    style: TextStyle(fontSize: 40, color: Colors.white),
                  ),
                  TextSpan(
                    text: "Cart",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // القائمة
            Expanded(                                      /////////
              child: ListView.builder(
                itemCount: l.length,
                itemBuilder: (_, i) => _itemCard(l[i], i),
              ),
            ),
            // الأسفل
            _buildBottomSection(),
          ],
        ),
      ),
    ),
    ),
  );

  Widget _itemCard(var it, int i) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(1),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(40),
      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
    ),
    child: Row(
      children: [
        const SizedBox(width: 20),
        // الصورة
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 100,
            height: 100,
            color: const Color(0xFFF8CCB4),
            child: Image.asset(it["image"], fit: BoxFit.fill),
          ),
        ),
        const SizedBox(width: 15),
        // التفاصيل
        Expanded(
          
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                it["name"],
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E2530),
                ),
              ),
              Text(
                "\$${it["price"]}",
                style: const TextStyle(
                  color: Color(0xffFF6B00),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                 _btn(CartManager.favoriteItems.contains(it["name"]) ? Icons.favorite : Icons.favorite_border,
                  () => setState(() => CartManager.toggleFavorite(it["name"]))),
                  const SizedBox(width: 10),
                  _btn(
                    Icons.delete_outline,
                    () => setState(() {
                      l.removeAt(i);
                      CartManager.save();
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
        // الكمية
        Container(
      
          decoration: BoxDecoration(
            color: const Color(0xffFFF4EE),
            borderRadius: BorderRadius.circular(40),
          ),
          child: Column(
            children: [
              IconButton(
             
                constraints: const BoxConstraints(),
                onPressed: () => setState(() {
                  it["qty"]++;
                  CartManager.save();
                }),
                icon: const Icon(Icons.add, color: Color(0xffFF6B00)),
              ),
              Text(
                "${it["qty"]}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E2530),
                ),
              ),
              IconButton(
              
                constraints: const BoxConstraints(),
                onPressed: it["qty"] > 1
                    ? () => setState(() {
                        it["qty"]--;
                        CartManager.save();
                      })
                    : null,
                icon: const Icon(Icons.remove, color: Color(0xffFF6B00)),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildBottomSection() => Column(
    children: [
      Container(
        padding: const EdgeInsets.only(top:15,bottom: 15),
        
        decoration: BoxDecoration(
          color: const Color(0xffC55F00).withOpacity(0.4),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Total",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "\$${t.toStringAsFixed(2)}",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CheckoutPage()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: Text(
            "Place Order",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: TColor.primaryText,
            ),
          ),
        ),
      ),
    ],
  );

  Widget _btn(IconData i, VoidCallback t) => GestureDetector(
    onTap: t,
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xffFFF4EE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(i, color: const Color(0xffFF6B00), size: 20),
    ),
  );
}
