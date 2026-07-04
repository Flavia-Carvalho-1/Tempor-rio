import 'package:get/get.dart';
import 'home_page.dart';

class AppRoutes {
  static const home = '/home';

  static final pages = [
    GetPage(name: home, page: () => HomePage()),
  ];
}
