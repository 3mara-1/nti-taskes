import 'package:flutter/material.dart';
import 'package:learn2/feature/model/model.dart';
import 'package:learn2/feature/view/widget/custom_card_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: doctorList.length,
          itemBuilder: (context, index) {
            return DoctorCard(doctor: doctorList[index]);
          },
        ),
      ),
    );
  }
}