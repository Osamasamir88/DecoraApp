import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/item_medel.dart';
import '../pages/produt_details_screen.dart';
import 'custom_footer_item.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.itemMedel});
  final ItemMedel itemMedel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProdutDetailsScreen(itemMedel: itemMedel,)),
        );
      },
      child: SizedBox(
        width: 193,
        height: 309,
        child: Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 177,
                      height: 183,
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Color(0xffE3E3E3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset(itemMedel.image),
                    ),
                    Gap(10),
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
                    //Gap(5),
                    CustomFooterItem(itemMedel: itemMedel),
                  ],
                ),

                Positioned(
                  bottom: 107,
                  left: 5,
                  child: SvgPicture.asset('assets/HomePage/Frame 8.svg'),
                ),

                Positioned(
                  bottom: 107,
                  right: 5,
                  child: SvgPicture.asset('assets/HomePage/Frame 9.svg'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
