import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:pasflutterapp/controller/mainmenu_controller.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final controller = Get.put(MainMenuController());
  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: IndexedStack(children: 
      controller.listpages,
      index: controller.selectedIndex.value,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: controller.selectedIndex.value,
        onTap: controller.changePage,
        items:[
            BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            label: "Feat",
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "Profile",
            ),
        ]
      ),
    ));
  }
}