import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/data/models/Categories.dart';

class CategoriesViewModel extends GetxController {
  var categories = <Categories>[].obs;
  var searchQuery = ''.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      final response =
      await http.get(Uri.parse("https://dummyjson.com/products/categories"));

      if (response.statusCode == 200) {
        final List<dynamic> items = json.decode(response.body);
        categories.value =
            items.map((e) => Categories.fromJson(e)).toList();
      } else {
        Get.snackbar("Error", "Failed to fetch categories");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  List<Categories> get filteredCategories {
    if (searchQuery.isEmpty) return categories;
    return categories
        .where((p) =>
        p.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
