import 'package:pasflutterapp/pages/detailmakananpage.dart';
import 'package:pasflutterapp/pages/loginpage.dart';
import "package:pasflutterapp/pages/main_menu.dart";
import 'package:pasflutterapp/pages/splashscreen.dart';
import 'package:get/get.dart';
class Routes {
  static const String main_menu = "/main_menu";
  static const String login = "/login_page";
  static const String detail_makanan = "/detailmakanan";
  static const String splashscreen = "/splashscreen";

  static final myPages = [
    GetPage(name: main_menu,page: () => MainMenuPage()),
    GetPage(name: login, page:() => Loginpage()),
    GetPage(name: detail_makanan,page: ()=> DetailMakananPage()),
    GetPage(name: splashscreen, page: ()=>Splashscreen()),
  ];
}