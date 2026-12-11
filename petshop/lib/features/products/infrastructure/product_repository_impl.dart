import 'package:petshop/features/products/domain/product.dart';
import 'package:petshop/features/products/domain/product_repository.dart';
import 'package:petshop/features/products/infrastructure/remote/product_api.dart';
import 'package:petshop/features/products/infrastructure/remote/product_dto.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApi api;

  const ProductRepositoryImpl({required this.api});

  @override
  Future<List<Product>> getProducts() async {
    List<ProductDto> dtos = await api.getProducts();

    return dtos
        .map(
          (dto) => Product(
            id: dto.id,
            name: dto.name,
            image: dto.image,
            description: dto.description,
            price: dto.price,
            stock: dto.stock,
          ),
        )
        .toList();
  }
}
