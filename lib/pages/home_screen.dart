import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/best_seller_list_view.dart';
import '../widgets/custom_category.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/item_list_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = ['Chairs', 'Cupboard', 'Tables', 'Lamps'];
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF8F8F8),
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Discover The Best \nFurniture.',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff416954),
                ),
              ),
              Image.asset(
                'assets/HomePage/Ellipse 1.png',
                width: 54,
                height: 54,
              ),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(15),
        
              CustomSearchBar(),
        
              Gap(15),
        
              Text(
                'Categories',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff416954),
                ),
              ),
        
              Gap(10),
        
              // Categories List View
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => Gap(12),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: CustumCategory(
                        categoryName: categories[index],
                        isSelected: selectedIndex == index,
                      ),
                    );
                  },
                ),
              ),
        
              Gap(15),
        
              ItemsListView(),
        
              Gap(15),
        
              Text(
                'Best Seller',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff416954),
                ),
              ),
        
              Gap(10),
        
              BestSellerListView(),
            ],
          ),
        ),
      ),
    );
  }
}