import 'package:flutter/material.dart';
import 'package:taxxon/core/constants/app_colors.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.white,
      currentIndex: currentIndex,
      selectedItemColor: AppColors.blue,
      showUnselectedLabels: true,
      onTap: onTap,
      items: [

        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_3_outlined),
          label: 'League',
        ),
      ],
    );
  }
}