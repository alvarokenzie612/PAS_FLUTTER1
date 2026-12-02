import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Belajar Flutter PPLG 3',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: Routes.login,
      getPages: Routes.myPages,
    );
  }
}
