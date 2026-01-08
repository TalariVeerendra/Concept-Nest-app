// import 'package:e_commerce/controllers/navigation_controller.dart';
import 'package:conceptnest/controller/navigation_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:sarle/controllers/navigation_controller.dart';

class BottomNavigationScreen extends StatelessWidget {
  const BottomNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController =
        Get.find<NavigationController>();
    return Obx(
      () => ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: navigationController.currentIndex.value,
          onTap: (index) => navigationController.currentIndex(index),

          showSelectedLabels: true,
          showUnselectedLabels: false,
          // backgroundColor: Colors.yellow,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          iconSize: 30,

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_rounded),
              label: 'Explanation',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book_rounded),
              label: 'My Learning',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
