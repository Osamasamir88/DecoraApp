import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustumCategory extends StatelessWidget {
  const CustumCategory({super.key, required this.categoryName, required this.isSelected});
  final String categoryName;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: 93,
      height: 35,
      duration: Duration(milliseconds: 300),
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 18),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xff416954) : Color(0xffF2F2F2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          categoryName,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isSelected ? Color(0xffFFFFFF) : Color(0xff416954),
          ),
        ),
      ),
    );
  }
}
