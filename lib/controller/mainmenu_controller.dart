import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:pasflutterapp/menu/featpage.dart';
import 'package:pasflutterapp/menu/homepage.dart';
import 'package:pasflutterapp/menu/profilepage.dart';

class MainMenuController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void changePage(int index) {
    selectedIndex.value = index;
  }

  List<Widget> listpages = [Homepage(),FeatPage(),ProfilePage()];
}