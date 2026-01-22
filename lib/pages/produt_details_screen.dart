import 'package:decora/models/item_medel.dart';
import 'package:decora/widgets/add_to_cart.dart';
import 'package:decora/widgets/item_details.dart';
import 'package:decora/widgets/selecting_color_quantity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ProdutDetailsScreen extends StatelessWidget {
  const ProdutDetailsScreen({super.key, required this.itemMedel});
  final ItemMedel itemMedel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ItemDetails(itemMedel: itemMedel),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Modern Chair',
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff304E3E),
                        ),
                      ),
                      SvgPicture.asset('assets/ProductDetails/Frame 16.svg'),
                    ],
                  ),

                  Gap(10),
                  Text(
                    'Armchair',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff8E8E8E),
                    ),
                  ),

                  Gap(10),
                  Text(
                    'The simple and elegant shape makes it very suitable for those for you who like those of you who wants a minimalist room Read More',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff8E8E8E),
                    ),
                  ),

                  Gap(10),

                  Row(
                    children: [
                      Image.asset(
                        'assets/ProductDetails/Rectangle 36.png',
                        width: 53,
                        height: 50,
                      ),
                      Gap(5),
                      Image.asset(
                        'assets/ProductDetails/Rectangle 37.png',
                        width: 53,
                        height: 50,
                      ),
                      Gap(5),
                      Image.asset(
                        'assets/ProductDetails/Rectangle 38.png',
                        width: 53,
                        height: 50,
                      ),
                    ],
                  ),

                  Gap(10),

                  // color & quantity
                  SelectingColorAndQuantity(),

                  Gap(15),

                  // add to cart
                  AddToCart(itemMedel: itemMedel),

                  Gap(15),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}





