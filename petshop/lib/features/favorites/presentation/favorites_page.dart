import 'package:flutter/material.dart';
import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/presentation/product_card.dart';
import 'package:petshop/features/products/presentation/product_detail_page.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

class FavoritesPage extends StatelessWidget {
  final ProductsViewModel viewModel;
  const FavoritesPage({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.favorites.isEmpty) {
          return const Center(child: Text('No favorites yet'));
        }

        return ListView.builder(
          itemCount: viewModel.favorites.length,
          itemBuilder: (context, index) {
            Product product = viewModel.favorites[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailPage(
                      product: product,
                      viewModel: viewModel,
                    ),
                  ),
                );
              },
              child: ProductCard(
                product: product,
                trailing: IconButton(
                  tooltip: 'Remove from favorites',
                  onPressed: () => viewModel.toggleFavoriteProduct(product.id),
                  icon: const Icon(Icons.favorite),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
