import 'package:flutter/material.dart';
import 'package:resturant/view/screen/splash_screen.dart';

void main() {
  runApp( Recipes());
}

class Recipes extends StatelessWidget {
  const Recipes({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(


      home :SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}