import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectingColorAndQuantity extends StatefulWidget {
  const SelectingColorAndQuantity({super.key});

  @override
  State<SelectingColorAndQuantity> createState() =>
      _SelectingColorAndQuantityState();
}

class _SelectingColorAndQuantityState extends State<SelectingColorAndQuantity> {
  int selectedColorIndex = 0;
  int numOfItems = 1;

  final List<Color> colors = [
    Color(0xff708483),
    Color(0xff626060),
    Color(0xffFF3434),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Color',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xff416954),
          ),
        ),

        Spacer(flex: 1),

        Row(
          children: List.generate(colors.length, (index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedColorIndex = index;
                });
              },
              child: Container(
                width: 30,
                height: 30,
                margin: EdgeInsets.only(right: 10),
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selectedColorIndex == index
                        ? Colors.brown
                        : Colors.transparent,
                    width: 3,
                  ),
                ),

                child: CircleAvatar(backgroundColor: colors[index]),
              ),
            );
          }),
        ),

        Spacer(flex: 6),

        // selecting quantity
        Container(
          width: 115,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xffCDCBCB),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      numOfItems++;
                    });
                  },
                  icon: Icon(Icons.add),
                ),
              ),

              Text(
                '$numOfItems',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      if (numOfItems > 0) {
                        numOfItems--;
                      }
                    });
                  },
                  icon: Icon(Icons.remove),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}