
import 'package:deliveryboyapp/view/home/home_page.dart';
import 'package:deliveryboyapp/view/profile_screen/profile_screen.dart';
import 'package:deliveryboyapp/viewmodel/bottom_nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BottomNav extends StatelessWidget {
   const BottomNav({super.key});

  final List<Widget> screens = const [
    HomePage(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final navProvider = Provider.of<BottomNavProvider>(context);

    return Scaffold(
      body: screens[navProvider.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navProvider.currentIndex,
        onTap: (index) => navProvider.updateIndex(index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.delivery_dining),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}


