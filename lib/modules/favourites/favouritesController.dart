import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/models/Producta.dart';

class FavoritesController extends GetxController {
  var favorites = <Product>[].obs;
  var searchQuery = "".obs;
  final storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // Load favorites from storage
    List? saved = storage.read<List>('favorites');
    if (saved != null) {
      favorites.value = saved.map((e) => Product.fromJson(e)).toList();
    }
    // Save whenever favorites changes
    ever(favorites, (_) {
      storage.write('favorites', favorites.map((p) => p.toJson()).toList());
    });
  }

  void toggleFavorite(Product product) {
    if (favorites.contains(product)) {
      favorites.remove(product);
    } else {
      favorites.add(product);
    }
  }

  bool isFavorite(Product product) {
    return favorites.contains(product);
  }

  List<Product> get filteredFavorites {
    if (searchQuery.value.isEmpty) return favorites;
    return favorites
        .where((p) =>
        p.category.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
