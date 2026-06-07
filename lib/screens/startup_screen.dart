import 'package:flutter/material.dart';
import 'package:food_delivry_app/screens/welcome_screen.dart';

class startPage extends StatefulWidget {
  const startPage({super.key});

  @override
  State<startPage> createState() => _startPageState();
}

class _startPageState extends State<startPage> {
  @override  // intite  موجودة في الكلاس غر بنعدل عليها 
  void initState() { 
    super.initState();
    goWelcomePage();
  }

  void goWelcomePage() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const welcomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            "assets/images/background_loading_screen.PNG",
            width: media.width,
            height: media.height,
            fit: BoxFit.cover,
          ),

          Image.asset(
            "assets/images/loading_logo.PNG",
            width: media.width * 0.8,
            height: media.width * 0.8,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
