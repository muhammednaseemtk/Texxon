import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taxxon/controller/main_controller.dart';
import 'package:taxxon/view/auth/login_screen.dart';
import 'package:taxxon/view/home/home_screen.dart';
import 'package:taxxon/view/home/widget/bottom_nav_bar.dart';
import 'package:taxxon/view/profile/profile_screen.dart';

class MainScreen extends StatelessWidget {
   MainScreen({super.key});

  final List<Widget> pages =  [
    HomeScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MainScreenController>(
        builder: (context, value, child) =>
            IndexedStack(
              index: value.currentIndex,
              children: pages,
            ),
      ),
      bottomNavigationBar: Consumer<MainScreenController>(
        builder: (context, value, child) =>
            BottomNavBar(
              currentIndex: value.currentIndex,
              onTap: value.changeIndex,
            ),
      ),
    );
  }
}