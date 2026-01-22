import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../models/item_medel.dart';
import 'best_seller_item.dart';

class BestSellerListView extends StatelessWidget {
  BestSellerListView({super.key});
  final List<ItemMedel> items = [
    ItemMedel(
      image: 'assets/HomePage/Rectangle 29.png',
      name: 'Yellow Chair',
      price: '₹ 10,500',
    ),
    ItemMedel(
      image: 'assets/HomePage/Rectangle 33.png',
      name: 'Brown Chair',
      price: '₹ 7,000',
    ),
    ItemMedel(
      image:
          'assets/HomePage/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png',
      name: 'Modern Chair',
      price: '₹ 12,500',
    ),
    ItemMedel(
      image:
          'assets/HomePage/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1 (1).png',
      name: 'Minimalist Chair',
      price: '₹ 8,300',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 108,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return BestSellerItem(itemMedel: items[index]);
        },
        separatorBuilder: (context, index) => Gap(10),
        itemCount: items.length,
      ),
    );
  }
}
