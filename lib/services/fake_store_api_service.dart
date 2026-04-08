import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() {
    if (statusCode == null) {
      return message;
    }
    return 'HTTP $statusCode: $message';
  }
}

class FakeStoreApiService {
  FakeStoreApiService({http.Client? client})
    : _client = client ?? http.Client();

  static const String _baseUrl = 'https://fakestoreapi.com';
  final http.Client _client;

  Future<List<Product>> fetchProducts() async {
    final response = await _client
        .get(Uri.parse('$_baseUrl/products'))
        .timeout(const Duration(seconds: 15));

    _throwIfFailed(response);

    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw ApiException('Respuesta invalida al cargar productos.');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }

  Future<Product> fetchProductById(int id) async {
    final response = await _client
        .get(Uri.parse('$_baseUrl/products/$id'))
        .timeout(const Duration(seconds: 15));

    _throwIfFailed(response);

    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw ApiException('Respuesta invalida al cargar detalle.');
    }

    return Product.fromJson(decoded);
  }

  Future<Product> createProduct(Product product) async {
    final response = await _client
        .post(
          Uri.parse('$_baseUrl/products'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(product.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    _throwIfFailed(response);

    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw ApiException('Respuesta invalida al crear producto.');
    }

    return Product.fromJson(decoded);
  }

  Future<Product> updateProduct(int id, Product product) async {
    final response = await _client
        .put(
          Uri.parse('$_baseUrl/products/$id'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(product.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    _throwIfFailed(response);

    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw ApiException('Respuesta invalida al actualizar producto.');
    }

    return Product.fromJson(decoded);
  }

  Future<bool> deleteProduct(int id) async {
    final response = await _client
        .delete(Uri.parse('$_baseUrl/products/$id'))
        .timeout(const Duration(seconds: 15));

    _throwIfFailed(response);
    return true;
  }

  void _throwIfFailed(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        'La API respondio con error.',
        statusCode: response.statusCode,
      );
    }
  }
}
