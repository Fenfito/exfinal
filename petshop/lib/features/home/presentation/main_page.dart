import 'package:flutter/material.dart';
import 'package:petshop/core/service_locator.dart';
import 'package:petshop/features/cart/presentation/cart_page.dart';
import 'package:petshop/features/cart/presentation/cart_view_model.dart';
import 'package:petshop/features/favorites/presentation/favorites_page.dart';
import 'package:petshop/features/products/presentation/products_page.dart';
import 'package:petshop/features/products/presentation/products_view_model.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final ProductsViewModel productsViewModel = getIt<ProductsViewModel>();
  final CartViewModel cartViewModel = getIt<CartViewModel>();

  late final List<Widget> pages = [
    ProductsPage(viewModel: productsViewModel),
    FavoritesPage(viewModel: productsViewModel),
    CartPage(viewModel: cartViewModel),
  ];

  static const List<String> titles = ['Products', 'Favorites', 'Cart'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titles[selectedIndex])),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        destinations: [
          const NavigationDestination(
            selectedIcon: Icon(Icons.pets),
            icon: Icon(Icons.pets_outlined),
            label: 'Products',
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.favorite),
            icon: Icon(Icons.favorite_outline),
            label: 'Favorites',
          ),
          NavigationDestination(
            selectedIcon: const Icon(Icons.shopping_cart),
            icon: ListenableBuilder(
              listenable: cartViewModel,
              builder: (context, child) => Badge(
                isLabelVisible: cartViewModel.itemCount > 0,
                label: Text('${cartViewModel.itemCount}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
