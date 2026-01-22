import 'package:decora/models/item_medel.dart';
import 'package:flutter/material.dart';

class ItemDetails extends StatelessWidget {
  const ItemDetails({super.key, required this.itemMedel});

  final ItemMedel itemMedel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 428,
          height: 486,
          padding: EdgeInsets.all(60),
          color: Color(0xffE3E3E3),
          child: Image.asset(itemMedel.image, width: 205, height: 284),
        ),

        Positioned(
          bottom: 65,
          left: 45,
          child: Image.asset(
            'assets/ProductDetails/Ellipse 4.png',
            width: 291,
            height: 102,
          ),
        ),

        Positioned(
          bottom: 55,
          left: 180,
          child: Image.asset(
            'assets/ProductDetails/arrow-expand-03.png',
            width: 24,
            height: 24,
          ),
        ),

        Positioned(
          top: 40,
          right: 20,
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.circular(30),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite_border, size: 20),
            ),
          ),
        ),

        Positioned(
          top: 40,
          left: 20,
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_back_ios_new_outlined, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
