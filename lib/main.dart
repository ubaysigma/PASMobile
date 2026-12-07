import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "11PPLG2",
      initialRoute: Routes.splashscreen,
      getPages: Routes.myPages,
    );
  }
}
