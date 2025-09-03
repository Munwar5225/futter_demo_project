import 'package:flutter/material.dart';
import 'package:my_app/data/models/Categories.dart';
import 'package:my_app/modules/products/product_vieew.dart';
import '../../data/models/Producta.dart';

class CategoriesCard extends StatelessWidget {
  final Categories categorie;
  final List<Product> product;


  const CategoriesCard({
    super.key,
    required this.categorie,
    required this.product, // 👈 requires product, not products
  });


  @override
  Widget build(BuildContext context) {
    // ✅ pick the first product image for category display
    final String? imageUrl =
    product.isNotEmpty ? product.first.imageUrl : null;

    return InkWell(
      // onTap: () {
      //   // ✅ Navigate to products screen & pass products of this category
      //   // Navigator.push(
      //   //   context,
      //    // MaterialPageRoute(
      //       // builder: (_) => ProductsScreen(
      //       //   category: categorie,
      //       //   products: product, // pass the whole list
      //       // ),
      //     ),
      //   );
      // },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 🖼 Background Image
            if (imageUrl != null && imageUrl.isNotEmpty)
              Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              )
            else
              Container(
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, size: 50),
              ),

            // 🌑 Overlay
            Container(color: Colors.black45),

            // 📝 Category name
            Center(
              child: Text(
                categorie.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
