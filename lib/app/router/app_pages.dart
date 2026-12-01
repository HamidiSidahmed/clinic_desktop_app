import 'package:fellous_clinic/app/dependencies/binding.dart';
import 'package:fellous_clinic/view/home/home_page.dart';
import 'package:fellous_clinic/view/intro/intro_page.dart';
import 'package:get/get.dart';

class AppPages {
  static List<GetPage> pages = [
    GetPage(
      name: "/intro",
      page: () => const IntroPage(),
    ),
    GetPage(
        name: "/home",
        page: () => const HomePage(),
        bindings: [HomePageBinding()])
  ];
}
