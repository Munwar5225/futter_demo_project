import 'package:get/get.dart';
import 'package:my_app/modules/splash/splash_viewmodel.dart';

import 'categories_viewmodel.dart';

class CategoriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CategoriesViewModel());
  }
}