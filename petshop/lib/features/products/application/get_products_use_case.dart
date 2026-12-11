import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/domain/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  const GetProductsUseCase({required this.repository});

  Future<List<Product>> execute() async {
    return await repository.getProducts();
  }
}
