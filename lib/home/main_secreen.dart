import 'package:conceptnest/Learning/learning_screen.dart';
import 'package:conceptnest/account/account_screen.dart';
import 'package:conceptnest/controller/navigation_controller.dart';
import 'package:conceptnest/explanation/explanation_screen.dart';
import 'package:conceptnest/home/bottom_navigation_screen.dart';
import 'package:conceptnest/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class MainSecreen extends StatelessWidget {
  const MainSecreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController =
        Get.find<NavigationController>();
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          key: ValueKey(navigationController.currentIndex.value),
          index: navigationController.currentIndex.value,
          children: [HomeScreen(), ExplanationScreen(), LearningScreen(), AccountScreen()],
        ),
      ),
      bottomNavigationBar: BottomNavigationScreen(),
    );
  }
}
