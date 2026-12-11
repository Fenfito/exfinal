class ProductDto {
  final String id;
  final String name;
  final String image;
  final String description;
  final double price;
  final int stock;

  const ProductDto({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.stock,
  });

  /// Tolerant parsing: accepts alternative key names and numbers sent as text.
  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: (json['id'] ?? json['_id']).toString(),
      name: (json['name'] ?? json['title'] ?? '').toString(),
      image: (json['image'] ?? json['imageUrl'] ?? json['poster'] ?? '')
          .toString(),
      description: (json['description'] ?? '').toString(),
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      stock: int.tryParse(json['stock'].toString()) ?? 0,
    );
  }
}
