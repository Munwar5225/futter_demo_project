import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:my_app/modules/products/product_viewmodel.dart';

class productBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductsViewModel());
  }
}