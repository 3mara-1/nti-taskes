import 'package:flutter/material.dart';
import 'package:resturant/view/screen/Home.dart';

class SplashScreen extends StatefulWidget {
const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 6), () {
      Navigator.pushReplacement(context,
       MaterialPageRoute(builder: (context) => Home())
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFF7B00),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text( 
              'Welcome to the Recipes App',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),
            Icon(Icons.local_restaurant, 
              size: 100, 
              color: Colors.white,
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(
              color:Color(0xFFfffFFF), 
              strokeWidth: 4.0,
            ),


          ],
        ),
      ),
    );
  }
}