import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/modules/categories/cateforiesCard.dart';
import 'package:my_app/modules/categories/categories_viewmodel.dart';
import 'package:my_app/modules/products/product_viewmodel.dart';
import '../../data/models/Producta.dart';

class CategoriesScreen extends StatelessWidget {
  final CategoriesViewModel controller = Get.put(CategoriesViewModel());
  final ProductsViewModel prodductcontroller = Get.put(ProductsViewModel());

  CategoriesScreen({super.key});

  /// 🔹 Helper method to group products by category
  Map<String, List<Product>> groupByCategory(List<Product> products) {
    final Map<String, List<Product>> grouped = {};
    for (var product in products) {
      if (product.category.isEmpty) continue;

      if (!grouped.containsKey(product.category)) {
        grouped[product.category] = [];
      }
      grouped[product.category]!.add(product);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔎 Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search categories...",
                prefixIcon: const Icon(Icons.search),
                border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) => controller.searchQuery.value = value,
            ),
            const SizedBox(height: 10),

            // 📊 Product count
            Obx(() => Text(
              "Results found: ${controller.filteredCategories.length}",
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            )),
            const SizedBox(height: 10),

            // 📦 Category grid
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value ||
                    prodductcontroller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.filteredCategories.isEmpty) {
                  return const Center(child: Text("No categories found"));
                }

                // 🔹 Group products by category
                final grouped = groupByCategory(prodductcontroller.products);

                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemCount: controller.filteredCategories.length,
                  itemBuilder: (context, index) {
                    final category = controller.filteredCategories[index];
                    final productsInCategory =
                        grouped[category.name] ?? []; // products of this category
                    return CategoriesCard(
                      categorie: category,
                      product: productsInCategory.isNotEmpty
                          ? productsInCategory
                          : [Product.empty()], // fallback with one empty product
                    );

                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
