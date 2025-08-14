import 'package:get/get.dart';

import '../modules/dev/bindings/dev_binding.dart';
import '../modules/dev/views/dev_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.DEV,
      page: () => const DevView(),
      binding: DevBinding(),
    ),
  ];
}
