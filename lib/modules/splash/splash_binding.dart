

import 'package:get/get.dart';
import 'package:my_app/modules/splash/splash_viewmodel.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashViewmodel());
  }
}
