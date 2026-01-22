import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/item_medel.dart';

class CustomFooterBestSellerItem extends StatelessWidget {
  const CustomFooterBestSellerItem({
    super.key,
    required this.itemMedel,
  });

  final ItemMedel itemMedel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          itemMedel.price,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
    
        Gap(12),
    
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: Color(0xff416954),
          ),
          child: IconButton(
            onPressed: () {},
            icon: Icon(Icons.add, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
