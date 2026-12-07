import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/models/loginmodel.dart';
import 'package:http/http.dart' as http;
import 'package:pasflutterapp/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  TextEditingController txtusername = TextEditingController();
  TextEditingController txtpassword = TextEditingController();

  var isLoading = false.obs;
  var loginModel = Rxn<LoginModel>();

  void login () async {
    if(txtusername.text.toString().isEmpty || txtpassword.text.toString().isEmpty)
    {
      Get.snackbar("ERROR", "Ada yang kosong");
    }else{
      try{
        isLoading.value =true;
        final url = Uri.parse("https://mediadwi.com/api/latihan/login");
        final response = await http.post(url,body: {
          "username" : txtusername.text.toString(),
          "password" : txtpassword.text.toString()
        });

        if(response.statusCode == 200)
        {
          loginModel.value = loginModelFromJson(response.body);

          if(loginModel.value?.status == true)
          {
            final prefs = await 
            SharedPreferences.getInstance();
            await prefs.setString('token', loginModel.value?.token ?? '');
            Get.snackbar("Pesan", loginModel.value?.message ?? "BERHASIL");
            Get.offAllNamed(Routes.main_menu);
          }else{
            Get.snackbar("PESAN", loginModel.value?.message ?? "GAGAL");
          }
        }else{
          Get.snackbar("Gagal", "Cek Internet Connection");
        }
      }
      catch(e)
      {
        Get.snackbar("GAGAL", e.toString());
      }
      finally
      {
        isLoading.value = false;
      }
    }
  }
}