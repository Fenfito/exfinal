import 'package:flutter/material.dart';
import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/presentation/product_card.dart';
import 'package:petshop/features/products/presentation/product_detail_page.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

class ProductsPage extends StatelessWidget {
  final ProductsViewModel viewModel;
  const ProductsPage({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (viewModel.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(viewModel.errorMessage!),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: viewModel.loadProducts,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: viewModel.loadProducts,
          child: ListView.builder(
            itemCount: viewModel.products.length,
            itemBuilder: (context, index) {
              Product product = viewModel.products[index];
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
                child: ProductCard(product: product),
              );
            },
          ),
        );
      },
    );
  }
}
