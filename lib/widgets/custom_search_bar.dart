import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      backgroundColor: WidgetStatePropertyAll(Colors.white),
      leading: Icon(Icons.search),
      hintText: 'Search for furniture',
      trailing: [
        SvgPicture.asset('assets/HomePage/Line 1.svg'),
        Gap(10),
        SvgPicture.asset('assets/HomePage/audio-settings-01.svg'),
        Gap(15),
      ],
    );
  }
}
