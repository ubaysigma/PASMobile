import 'package:flutter/material.dart';
import 'package:pasflutterapp/components/mybutton.dart';
import 'package:pasflutterapp/components/mytextfield.dart';
import 'package:pasflutterapp/controller/logincontroller.dart';
import 'package:get/get.dart';


class Loginpage extends StatelessWidget {
  Loginpage({super.key});

  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Page"),),
      body: Center(
        child: Column(
          children: [
            Mytextfield(hint: "Username", controller: controller.txtusername),
            Mytextfield(hint: "Password", controller: controller.txtpassword, isPassword: true),
            Obx(() => controller.isLoading.value ? Center(child: CircularProgressIndicator(),):
            MyButton(text: "Login", onPressed: ()
            {
              controller.login();
            },)
            )
          ],
        ),
      ),
    );
  }
}