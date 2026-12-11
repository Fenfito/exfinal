import 'package:flutter/material.dart';
import 'package:petshop/features/favorites/application/get_favorites_use_case.dart';
import 'package:petshop/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:petshop/features/products/application/get_products_use_case.dart';
import 'package:petshop/features/products/domain/product.dart';

class ProductsViewModel extends ChangeNotifier {
  final GetProductsUseCase getProducts;
  final GetFavoritesUseCase getFavorites;
  final ToggleFavoriteUseCase toggleFavorite;

  ProductsViewModel({
    required this.getProducts,
    required this.getFavorites,
    required this.toggleFavorite,
  }) {
    loadProducts();
  }

  List<Product> products = [];
  List<String> favoriteIds = [];
  bool isLoading = false;
  String? errorMessage;

  List<Product> get favorites =>
      products.where((product) => favoriteIds.contains(product.id)).toList();

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await getProducts.execute();
      favoriteIds = await getFavorites.execute();
    } catch (_) {
      errorMessage = 'Could not load products. Check your connection.';
    }

    isLoading = false;
    notifyListeners();
  }

  bool isFavorite(String id) {
    return favoriteIds.contains(id);
  }

  Future<void> toggleFavoriteProduct(String id) async {
    await toggleFavorite.execute(id);
    favoriteIds = await getFavorites.execute();
    notifyListeners();
  }
}
