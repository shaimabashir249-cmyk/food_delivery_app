import 'package:flutter/material.dart';

import 'package:food_delivry_app/common/common_extention.dart';
import 'package:food_delivry_app/screens/Home_page.dart';
import 'package:food_delivry_app/screens/menue.dart';
import 'package:food_delivry_app/screens/more_page.dart';


import 'package:food_delivry_app/screens/offers_page.dart';
import 'package:food_delivry_app/screens/profile_screen.dart';

class footerPage extends StatefulWidget {
  const footerPage({super.key});

  @override
  State<footerPage> createState() => _footerPageState();
}

class _footerPageState extends State<footerPage> {
  int selected = 2;

  final pages = [ // يجيب صفحة يحطها في الفوتر 
    MenuPage(), // Menu page.
    OffersPage(), // Offer page.
    HomePage(),
    ProfileScreen(), // profile page.
    MorePage(), // More page.
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selected],  // نحمل فوتر تطلع الهوم
      floatingActionButton: Container(
        width: 70.0,
        height: 70.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.orange,width: 3)
        ),
        child: FloatingActionButton(
          
          backgroundColor: selected == 2 ? Colors.orange : Colors.grey[300],
          shape: const CircleBorder(),
          

          onPressed: () {
            setState(() {
              selected = 2;
            });
          },

          child:  Icon(Icons.home, color: selected  == 2 ? Colors.white : Colors.orange, size: 30.0),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Container(
        
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(blurRadius: 8, color: Color.fromARGB(255, 124, 124, 124)),
          ],
        ),

        child: BottomAppBar(
          color: Colors.white,
          shape: const CircularNotchedRectangle(),
          notchMargin: 15.0,

          child: SizedBox(
            height: 75,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [
                item(Icons.grid_view, "Menu", 0),

                item(Icons.local_offer, "Offer", 1),

                const SizedBox(width: 40),

                item(Icons.person, "Profile", 3),

                item(Icons.menu, "More", 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget item(IconData icon, String title, int index) {
    bool active = selected == index;

    return InkWell( // زي البطمة 
      onTap: () {
        setState(() {
          selected = index;
        });
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(
            icon,
            color: active ? Colors.orange : TColor.primaryText,
            size: 30.0,
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: TextStyle(
              color: active ? Colors.orange : TColor.primaryText,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}