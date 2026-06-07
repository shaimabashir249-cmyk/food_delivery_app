import 'package:flutter/material.dart';
import 'package:food_delivry_app/auth_widgets.dart';
import 'package:food_delivry_app/common/common_extention.dart';

import 'package:food_delivry_app/screens/footer/footer.dart';
class sliderPage extends StatefulWidget {
  const sliderPage({super.key});

  @override
  State<sliderPage> createState() => _sliderPageState();
}

class _sliderPageState extends State<sliderPage> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentIndex = 0;

  final List<Widget> _slides = [
    _buildSlide(
      'Choose your favorite food',
      'Discover the best meals from over 1000 restaurants, with fast delivery to your doorstep',
      Image.asset('assets/images/slide1.PNG', width: 300),
    ),
    _buildSlide(
      'Fast Delivery',
      'Deliver food quickly to your home, serving you wherever you are',
      Image.asset('assets/images/slide2.PNG', width: 300),
    ),
    _buildSlide(
      'Live Tracking',
      'Track your order live in the app from the moment you confirm it',
      Image.asset('assets/images/slide3.PNG', width: 250),
    ),
  ];

  static Widget _buildSlide(String text1, String text2, Image img) {
    return Column(
      children: [
        img,
        SizedBox(height: 60),
        Padding(
          padding: EdgeInsets.only(left: 40.0, right: 40.0),
          child: Column(
            children: [
              Text(
                text1,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25.0),
              ),
              SizedBox(height: 15),
              Text(
                text2,
                textAlign: TextAlign.center,
                style: TextStyle( fontSize: 15.0),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _nextPage() {
    if (_currentIndex < _slides.length - 1) {
      _pageController.animateToPage(
        _currentIndex + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: media.width,
                  height: media.width * 1.7,

                  child: PageView(
                    controller: _pageController,    // يغير الصورة والتكست في نفس الصفحة
                    onPageChanged: (index) =>
                        setState(() => _currentIndex = index),
                    children: _slides,
                  ),
                ),

                Positioned(   // النقط
                  top: media.width + 10,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_slides.length, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentIndex == index ? 12 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentIndex == index
                              ? TColor.primary
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsGeometry.only(left: 30, right: 30),
              child:AuthUIComponents.primaryButton(
                text: "Next",
               onPressed: () {
                  if (_currentIndex == _slides.length - 1) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => footerPage()),
                    );
                  } else {
                    _nextPage();
                  }
                },
                color: TColor.primary,


              ),
            ),
          ],
        ),
      ),
    );
  }
}