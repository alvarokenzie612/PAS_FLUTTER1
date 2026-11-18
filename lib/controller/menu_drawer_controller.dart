import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/menu/home_page.dart';
import 'package:pas_flutter/menu/profile_page.dart';
import 'package:pas_flutter/menu/feat_page.dart';

class MenuDrawerController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> listPages = [
    HomePage(),
    ProfilePage(),
    FeatPage(),
  ];
}
