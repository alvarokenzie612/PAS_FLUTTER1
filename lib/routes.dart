import 'package:get/get.dart';
import 'package:pas_flutter/pages/login_page.dart';
import 'package:pas_flutter/menu/home_page.dart';
import 'package:pas_flutter/menu/profile_page.dart';
import 'package:pas_flutter/menu/feat_page.dart';

class Routes {
  static const String login = '/login';
  static const String menuDrawer = '/menuDrawer';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String feat = '/feat';

  static final myPages = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: menuDrawer, page: () => HomePage()),
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: profile, page: () => ProfilePage()),
    GetPage(name: feat, page: () => FeatPage()),
  ];
}