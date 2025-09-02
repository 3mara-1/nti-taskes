import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
  const CustomTextForm({
    super.key,
    required this.controller,
    this.validator,
    this.hintText = 'Enter text',
    this.labelText = 'Text',
    this.prefixIcon = Icons.text_fields,
    this.suffixIcon,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String hintText;
  final String labelText;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    bool ob = suffixIcon != null;
    return TextFormField(
      keyboardType:keyboardType,
      
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      controller: controller,
      obscureText: ob,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        prefixIcon: Icon(prefixIcon),
        suffixIcon: IconButton(onPressed: () {
          ob=!ob;
          
        }, icon: Icon(suffixIcon)),
      ),
    );
  }
}
