import 'package:decora/pages/onboarding.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const DecoraApp());
}

class DecoraApp extends StatelessWidget {
  const DecoraApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Onboarding(),
      
    );
  }
}