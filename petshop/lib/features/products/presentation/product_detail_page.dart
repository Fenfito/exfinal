import 'package:flutter/material.dart';
import 'package:petshop/core/service_locator.dart';
import 'package:petshop/features/cart/presentation/cart_view_model.dart';
import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({
    super.key,
    required this.product,
    required this.viewModel,
  });

  final Product product;
  final ProductsViewModel viewModel;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final CartViewModel cart = getIt<CartViewModel>();
  int quantity = 1;

  Product get product => widget.product;

  void _increment() {
    if (quantity < product.stock) {
      setState(() => quantity++);
    }
  }

  void _decrement() {
    if (quantity > 1) {
      setState(() => quantity--);
    }
  }

  void _addToCart() {
    cart.add(product, quantity);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$quantity x ${product.name} added to cart')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasStock = product.stock > 0;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) => Scaffold(
        appBar: AppBar(
          title: Text(product.name, overflow: TextOverflow.ellipsis),
          actions: [
            IconButton(
              tooltip: 'Favorite',
              onPressed: () =>
                  widget.viewModel.toggleFavoriteProduct(product.id),
              icon: Icon(
                widget.viewModel.isFavorite(product.id)
                    ? Icons.favorite
                    : Icons.favorite_outline,
              ),
            ),
          ],
        ),
        body: ListView(
          children: [
            Hero(
              tag: 'product-${product.id}',
              child: Image.network(
                product.image,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  height: 260,
                  child: Icon(Icons.pets, size: 80),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    hasStock ? 'Stock: ${product.stock}' : 'Out of stock',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  const Text('Description:', style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(product.description),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton.filledTonal(
                        onPressed: hasStock ? _decrement : null,
                        icon: const Icon(Icons.remove),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          '$quantity',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: hasStock ? _increment : null,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: hasStock ? _addToCart : null,
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('Add to cart'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () =>
                        widget.viewModel.toggleFavoriteProduct(product.id),
                    icon: Icon(
                      widget.viewModel.isFavorite(product.id)
                          ? Icons.favorite
                          : Icons.favorite_outline,
                    ),
                    label: Text(
                      widget.viewModel.isFavorite(product.id)
                          ? 'Remove from favorites'
                          : 'Add to favorites',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
