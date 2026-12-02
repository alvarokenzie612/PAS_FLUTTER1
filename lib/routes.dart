import 'package:get/get.dart';
import 'package:pas_flutter/pages/login_page.dart';
import 'package:pas_flutter/pages/menu_drawer_page.dart';
import 'package:pas_flutter/pages/transaksi_page.dart';
import 'package:pas_flutter/menu/home_page.dart';
import 'package:pas_flutter/menu/profile_page.dart';
import 'package:pas_flutter/menu/feat_page.dart';

class Routes {
  static const String login = '/login';
  static const String menuDrawer = '/menuDrawer';
  static const String home = '/home';
  static const String transaksi = '/transaksi';
  static const String profile = '/profile';
  static const String feat = '/feat';

  static final myPages = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: menuDrawer, page: () => MenuDrawerPage()),
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: transaksi, page: () => TransaksiPage()),
    GetPage(name: profile, page: () => const ProfilePage()),
    GetPage(name: feat, page: () => FeatPage()),
  ];
}
