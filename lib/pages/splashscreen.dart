import 'package:flutter/material.dart';
import 'package:pasflutterapp/controller/splashscreen_controller.dart';
import 'package:get/get.dart';

class Splashscreen extends StatelessWidget {
  new({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashscreenController());
    return Scaffold(

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person,size: 80,),
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}