import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/item_medel.dart';
import 'custom_footer_best_seller_item.dart';

class BestSellerItem extends StatelessWidget {
  const BestSellerItem({super.key, required this.itemMedel});
  final ItemMedel itemMedel;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 266,
      height: 107,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              width: 106,
              height: 106,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0xffE3E3E3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(itemMedel.image),
            ),

            Gap(15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemMedel.name,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(5),
                Text(
                  'Armchair',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Gap(5),

                CustomFooterBestSellerItem(itemMedel: itemMedel),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

