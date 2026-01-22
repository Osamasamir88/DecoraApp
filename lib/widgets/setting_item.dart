import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingItem extends StatelessWidget {
  const SettingItem({super.key, required this.icon, required this.name});
  final String icon;
  final String name;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 343,
      height: 42,
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xffD9D9D9),
              borderRadius: BorderRadius.circular(7),
            ),
            child: SvgPicture.asset(icon),
          ),
          Spacer(flex: 1),
          Text(
            name,
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Spacer(flex: 8),
          SvgPicture.asset('assets/ProfileScreen/Group 8.svg'),
        ],
      ),
    );
  }
}
