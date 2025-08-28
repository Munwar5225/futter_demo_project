import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_app/modules/products/product_viewmodel.dart';

import 'ProductCard.dart';

class ProductsScreen extends StatelessWidget {
  final ProductsViewModel controller = Get.put(ProductsViewModel());

  ProductsScreen({super.key});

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
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) => controller.searchQuery.value = value,
            ),
            const SizedBox(height: 10),

            // 📊 Product count
            Obx(() => Text(
              "Total Products: ${controller.filteredProducts.length}",
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            )),
            const SizedBox(height: 10),

            // 📦 Product list
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.filteredProducts.isEmpty) {
                  return const Center(child: Text("No products found"));
                }
                return ListView.builder(
                  itemCount: controller.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = controller.filteredProducts[index];
                    return ProductCard(product: product);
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
