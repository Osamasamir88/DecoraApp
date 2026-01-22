import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/setting_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 428,
            height: 269,
            color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'My Profile',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff304E3E),
                  ),
                ),
                Gap(10),
                Image.asset(
                  'assets/ProfileScreen/Group 24.png',
                  width: 74,
                  height: 74,
                ),
                Gap(10),
                Text(
                  'Osama Samir',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff304E3E),
                  ),
                ),
                Gap(5),
                Text(
                  'samirosama127@gmail.com',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff304E3E),
                  ),
                ),
              ],
            ),
          ),

          Container(
            color: Color(0xffF9F8F8),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Account',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff828282),
                  ),
                ),
                Gap(15),
                SettingItem(icon: 'assets/ProfileScreen/Group 26.svg', name: 'Settings',),
                Gap(10),
                SettingItem(icon: 'assets/ProfileScreen/bell-ringing-02.svg', name: 'Notification',),
                Gap(10),
                SettingItem(icon: 'assets/ProfileScreen/clock-01.svg', name: 'Older History ',),

                Gap(35),
                Text(
                  'Account',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff828282),
                  ),
                ),

                Gap(15),

                SettingItem(icon: 'assets/ProfileScreen/lock-01.svg', name: 'Privacy & Policy'),
                Gap(10),
                SettingItem(icon: 'assets/ProfileScreen/Icon.svg', name: 'Terms & Conditions'),
                Gap(10),
                SettingItem(icon: 'assets/ProfileScreen/Icon (1).svg', name: 'Log Out'),
                Gap(10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

