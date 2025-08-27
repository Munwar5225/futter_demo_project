import 'package:get/get.dart';
import 'package:my_app/modules/profile/profile_viewmodel.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileViewmodel());
  }
}
