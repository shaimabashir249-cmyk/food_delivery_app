import 'package:flutter/material.dart';
import 'package:food_delivry_app/cart_manager.dart';
import 'package:food_delivry_app/common/common_extention.dart';

class FoodDetailsPage extends StatefulWidget {
  final String name;
  final String image;
  final String rate;
  final String price;

  const FoodDetailsPage({
    super.key,                  // لما نستدعاها في واجهة تانية
    required this.name,
    required this.image,
    required this.rate,
    required this.price,
  });

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {
  int quantity = 1;

  bool isFavorite = false;

  double rating = 4.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      body: Stack(
        children: [
          // IMAGE
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.58,
            width: double.infinity,

            child:  Image.asset(widget.image, fit: BoxFit.cover),
          ),

          // DARK EFFECT
          Container(
            height: MediaQuery.of(context).size.height * 0.58,

            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,

                // ignore: deprecated_member_use
                colors: [Colors.black.withOpacity(0.35), Colors.transparent],
              ),
            ),
          ),

          // PAGE
          Column(
            children: [
              // TOP BUTTONS
              SafeArea(  // متركبش فوق الساعة 
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      topButton(Icons.arrow_back_ios_new, () {
                        Navigator.pop(context);
                      }),

                      topButton(
                        isFavorite ? Icons.favorite : Icons.favorite_border,

                        () {
                         setState(() {
  isFavorite = !isFavorite;
  CartManager.toggleFavorite(widget.name); // <--- السطر المطلوب إضافته هنا
});
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // DETAILS CARD
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(25),

                decoration: const BoxDecoration(
                  color: Color(0xffFFF4EE),

                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),

                  boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // NAME + QUANTITY
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Expanded(
                          child: Text(
                            widget.name,

                            style: const TextStyle(
                              fontSize: 33,
                              height: 1.1,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff1E2530),
                            ),
                          ),
                        ),

                        Row(
                          children: [
                            glassButton(Icons.remove, () {
                              if (quantity > 1) {
                                setState(() {
                                  quantity--;
                                });
                              }
                            }),

                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),

                              child: Text(
                                quantity.toString(),

                                style: const TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            glassButton(Icons.add, () {
                              setState(() {
                                quantity++;
                              });
                            }),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // RATING + PRICE
                    Row(
                      children: [
                        Row(
                          children: List.generate(5, (index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  rating = index + 1.0;
                                });
                              },

                              child: Icon(
                                index < rating ? Icons.star : Icons.star_border,

                                color: const Color(0xffFF6B00),

                                size: 30,
                              ),
                            );
                          }),
                        ),

                        const Spacer(),

                        Text(
                          widget.price,

                          style: const TextStyle(
                            color: Color(0xffFF6B00),
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "Delicious food made with fresh ingredients and rich flavors. Fast delivery and amazing taste for your perfect meal experience.",

                      style: TextStyle(
                        height: 1.8,
                        fontSize: 17,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // BOTTOM BUTTONS
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                           setState(() {
  isFavorite = !isFavorite;
  CartManager.toggleFavorite(widget.name); // <--- السطر المطلوب إضافته هنا
});
                          },

                          child: Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.35),

                              borderRadius: BorderRadius.circular(22),

                              border: Border.all(
                                color: Colors.white.withOpacity(0.7),
                                width: 1.5,
                              ),
                            ),

                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              color: const Color(0xffFF6B00),

                              size: 32,
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: SizedBox(
                            height: 65,
                            child: ElevatedButton(
                              onPressed: () {
                                // تنظيف نص السعر وتحويله من String إلى double بأمان
                                // (حتى لو كان يحتوي على علامة $ مثل "$12.5")
                                double cleanPrice =
                                    double.tryParse(
                                      widget.price.replaceAll('\$', '').trim(),
                                    ) ??
                                    0.0;

                                // استدعاء دالة الإضافة من الكلاس المركزي
                                CartManager.addToCart(
                                  name: widget.name,
                                  image: widget.image,
                                  price: cleanPrice,
                                  qty: quantity, // الكمية المحددة في الصفحة
                                );

                                // إظهار رسالة النجاح
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: const Color(0xffFF6B00),
                                    content: Text(
                                      "${widget.name} added to cart",
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffFF6B00),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                ),
                              ),
                              child: const Text(
                                "Add To Cart",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // TOP BUTTON
  Widget topButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: IconButton(
        onPressed: onTap,

        icon: Icon(icon, color: const Color(0xffFF6B00)),
      ),
    );
  }

  // GLASS BUTTON
  Widget glassButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: 46,
        height: 46,

        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.25),

          borderRadius: BorderRadius.circular(16),

          border: Border.all(color: Colors.white.withOpacity(0.7), width: 1.5),

       
        ),

        child: Icon(icon, color:TColor.primary, size: 22),
      ),
    );
  }
}
