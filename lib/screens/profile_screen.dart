import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_delivry_app/cart_manager.dart';
import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/screens/checkout_page.dart';
import 'package:food_delivry_app/screens/login_screen.dart';
import 'package:food_delivry_app/screens/select_location_page.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String myAddress = "No address selected yet";

  @override
  void initState() {
    super.initState();
    _loadAddress(); // جلب العنوان من الذاكرة فور فتح الصفحة
  }

  // دالة قراءة العنوان المستقرة والمضمونة
  Future<void> _loadAddress() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('saved_address');
    if (saved != null && saved.isNotEmpty) {
      setState(() {
        myAddress = saved;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = user?.displayName ?? "person hellow";

    final boxDec = BoxDecoration(
      color: Colors.white.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.15),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/backgroundproofile.JPG",
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.35)),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                children: [
                  /// Header
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 42,
                          backgroundColor: const Color(0xFFE06E28),
                          child: Text(
                            name.isNotEmpty ? name[0].toUpperCase() : "S",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 18),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                user?.email ?? "shaimabashir249@gmail.com",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        /// Stats
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 22),
                          decoration: boxDec,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _st(
                                CartManager.cartItems
                                    .fold(
                                      0,
                                      (sum, item) => sum + (item["qty"] as int),
                                    )
                                    .toString(),
                                "Orders",
                              ),
                              _st(
                                CartManager.favoriteItems.length.toString(),
                                "Favorites",
                              ),
                              _st("3", "Addresses"),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        /// Order History
                        _menuCard(
                          Icons.shopping_bag_outlined,
                          "My Order",
                          null,
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CheckoutPage(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 14),

                        /// Address Box (تعديل الحفظ المضمون هنا)
                        _menuCard(
                          Icons.location_on_outlined,
                          "My Addresses",
                          myAddress,
                          () async {
                            final LatLng? location = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SelectLocationPage(),
                              ),
                            );

                            if (location != null) {
                              String tempAddress = "";
                              try {
                                await setLocaleIdentifier("ar");

                                List<Placemark> placemarks =
                                    await placemarkFromCoordinates(
                                      location.latitude,
                                      location.longitude,
                                    );

                                if (placemarks.isNotEmpty) {
                                  Placemark place = placemarks.first;
                                  String subLocality = place.subLocality ?? "";
                                  String locality = place.locality ?? "";

                                  if (subLocality.isNotEmpty) {
                                    tempAddress = "$subLocality, $locality";
                                  } else {
                                    tempAddress = locality;
                                  }
                                } else {
                                  tempAddress = "${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)}";
                                }
                              } catch (e) {
                                tempAddress = "${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)}";
                                print("Geocoding Error: $e");
                              }

                              // التحديث والحفظ الفعلي المتزامن لضمان عدم الضياع
                              setState(() {
                                myAddress = tempAddress;
                              });
                              final prefs = await SharedPreferences.getInstance();
                              await prefs.setString('saved_address', tempAddress);
                            }
                          },
                        ),

                        const SizedBox(height: 14),

                        /// Settings
                        _menuCard(
                          Icons.settings_outlined,
                          "Settings",
                          null,
                          () {},
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// Logout Button
                  SizedBox(
                    width: double.infinity,
                    height: 62,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: TColor.primary.withValues(alpha: 0.95),
                        elevation: 10,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        await GoogleSignIn().signOut();

                        if (context.mounted) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const loginPage(),
                            ),
                            (_) => false,
                          );
                        }
                      },
                      icon: const Icon(
                        Icons.logout_rounded,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _st(String number, String title) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }

  static Widget _menuCard(
    IconData icon,
    String title,
    String? subtitle,
    VoidCallback? onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Icon(icon, color: const Color(0xFFE06E28), size: 28),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 13),
              )
            : null,
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          color: Colors.white70,
          size: 18,
        ),
        onTap: onTap,
      ),
    );
  }
}