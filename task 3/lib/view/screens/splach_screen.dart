// import 'package:flutter/material.dart';
// import 'package:learn4/view/screens/home.dart';
// // تأكد من استيراد صفحة المنتجات

// // class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     // الانتظار لمدة 3 ثوانٍ ثم الانتقال إلى الصفحة الرئيسية
//     Future.delayed(const Duration(seconds: 3), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) =>  Home()),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.blue[800], // لون خلفية الشاشة
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // أيقونة أو لوجو التطبيق
//             const Icon(
//               Icons.shopping_cart,
//               size: 80,
//               color: Colors.white,
//             ),
//             const SizedBox(height: 20),
//             // اسم التطبيق
//             const Text(
//               'My Shop',
//               style: TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//             const SizedBox(height: 20),
//             // مؤشر تحميل
//             const CircularProgressIndicator(
//               valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
