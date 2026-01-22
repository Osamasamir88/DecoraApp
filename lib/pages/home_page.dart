import 'package:decora/pages/profile_screen.dart';
import 'package:flutter/material.dart';
import 'chart_screen.dart';
import 'favourite_screen.dart';
import 'home_screen.dart';
import 'notification_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  int currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: [
          NotificationScreen(),
          FavouriteScreen(),
          HomeScreen(),
          ChartScreen(),
          ProfileScreen()
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xffFFFFFF),
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Color(0xff416954),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(fontSize: 12,fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontSize: 12,fontWeight: FontWeight.w400),
        showUnselectedLabels: true,
        

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notification',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Chart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
