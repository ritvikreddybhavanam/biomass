import 'package:biomass/colors/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyDropdownButton extends StatefulWidget {
  final Function(String?) onChanged;

  const MyDropdownButton({super.key, required this.onChanged});

  @override
  _MyDropdownButtonState createState() => _MyDropdownButtonState();
}

class _MyDropdownButtonState extends State<MyDropdownButton> {
  String? _selectedItem;
  final List<String> _items = ['Buyer', 'Seller'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen, // background color of the button
        borderRadius: BorderRadius.circular(100),
      ),
      child: DropdownButton<String>(
        value: _selectedItem,
        hint: Text(
          "Select Role",
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        items:
            _items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            _selectedItem = newValue;
          });
          widget.onChanged(newValue);
        },
        dropdownColor: const Color(0xFF14AE5C), // color of the opened menu
        underline: const SizedBox(), // removes underline
        iconEnabledColor: Colors.white, // makes the arrow white
      ),
    );
  }
}
