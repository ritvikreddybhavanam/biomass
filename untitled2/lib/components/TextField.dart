import 'package:biomass/colors/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextField extends StatefulWidget {
  const MyTextField({
    super.key,
    required this.labelText,
    this.hintText,
    this.keyboardType,
    this.obscureText = false,
    required this.controller,
  });

  final String labelText;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final TextEditingController controller;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  final TextEditingController _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        controller: widget.controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          labelText: widget.labelText,
          hintText: widget.hintText,
          labelStyle: GoogleFonts.inter(fontSize: 16, color: AppColors.TextField),
        ),
      ),
    );
  }
}
