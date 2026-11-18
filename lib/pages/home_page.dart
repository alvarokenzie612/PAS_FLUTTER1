import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controller/menu_drawer_controller.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final menuDrawerController = Get.put(MenuDrawerController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: menuDrawerController.selectedIndex.value,
          children: menuDrawerController.listPages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFF1E1E1E),
          selectedItemColor: Colors.redAccent,
          unselectedItemColor: Colors.grey,

          currentIndex: menuDrawerController.selectedIndex.value,
          onTap: menuDrawerController.changeIndex,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
            ), //
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'Feat',
            ), //
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ), //
          ],
        ),
      ),
    );
  }
}
