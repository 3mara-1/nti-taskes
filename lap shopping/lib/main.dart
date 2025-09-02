import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:learn6/featuer/home/repository/auth/data/auth.dart';

import 'package:learn6/featuer/home/view/screens/signup_screen.dart';
import 'package:learn6/featuer/states/cubit/login_cubit.dart';

void main() {
  // Auth a = Auth();
  // a.registerData();
  // a.lodinData(email: "dghj.bb@fgg.bvc", password: "dghj.bb@fgg.bvc");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(create: (context) =>LoginCubit(), child: SignUp()),
    );
  }
}
