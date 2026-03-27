// my_text_field.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextField extends StatelessWidget {
  // 1. Declare the properties
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;

  // 2. Add them to the constructor
  const MyTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        controller: controller, // 3. Use the provided controller
        obscureText: obscureText, // 4. Use the provided value
        style: GoogleFonts.poppins(),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
          ),
          hintText: hintText, // 5. Use the provided hintText
          hintStyle: GoogleFonts.poppins(),
          fillColor: Colors.grey[200],
          filled: true,
        ),
      ),
    );
  }
}
