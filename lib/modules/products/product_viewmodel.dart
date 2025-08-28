import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../data/models/Producta.dart';

class ProductsViewModel extends GetxController {
  var products = <Product>[].obs;
  var searchQuery = ''.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    try {
      isLoading.value = true;
      final response =
      await http.get(Uri.parse("https://dummyjson.com/products?limit=100"));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List items = data['products'] ?? [];
        products.value = items.map((e) => Product.fromJson(e)).toList();

      } else {
        Get.snackbar("Error", "Failed to fetch products");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  List<Product> get filteredProducts {
    if (searchQuery.isEmpty) return products;
    return products
        .where((p) =>
    p.title.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        p.brand.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        p.category.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
