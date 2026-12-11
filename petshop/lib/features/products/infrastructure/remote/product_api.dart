import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:petshop/core/api_config.dart';
import 'package:petshop/core/session_store.dart';
import 'package:petshop/features/products/infrastructure/remote/product_dto.dart';

class ProductApi {
  final SessionStore session;

  const ProductApi({required this.session});

  Future<List<ProductDto>> getProducts() async {
    final Uri uri = Uri.parse('${ApiConfig.baseUrl}${ApiConfig.productsPath}');

    final http.Response response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        if (session.isLoggedIn) 'Authorization': 'Bearer ${session.token}',
      },
    );

    if (response.statusCode == HttpStatus.ok) {
      final dynamic json = jsonDecode(response.body);
      // The list may come directly or wrapped in an object.
      final List jsons = json is List
          ? json
          : (json['results'] ?? json['data'] ?? json['products'] ?? []) as List;
      return jsons
          .map((e) => ProductDto.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Failed to load products');
  }
}
