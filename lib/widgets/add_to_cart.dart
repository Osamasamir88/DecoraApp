import 'package:decora/models/item_medel.dart';
import 'package:decora/pages/chart_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddToCart extends StatelessWidget {
  const AddToCart({
    super.key,
    required this.itemMedel,
  });

  final ItemMedel itemMedel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ChartScreen()),
        );
      },
      child: Container(
        width: 370,
        height: 54,
        decoration: BoxDecoration(
          color: Color(0xff2C4939),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            'Add to card | ${itemMedel.price}',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}