import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/fake_store_api_service.dart';
import '../widgets/app_error_view.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';
import 'product_form_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final FakeStoreApiService _api = FakeStoreApiService();

  bool _isLoading = true;
  String? _errorMessage;
  List<Product> _products = const [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final products = await _api.fetchProducts();
      if (!mounted) {
        return;
      }
      setState(() {
        _products = products;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = 'No se pudo cargar la lista de productos.\n$error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  int _gridColumnsForWidth(double width) {
    if (width >= 1100) return 5;
    if (width >= 800) return 4;
    if (width >= 600) return 3;
    if (width >= 380) return 2;
    return 1;
  }

  Future<void> _openCreateForm() async {
    final created = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => const ProductFormScreen()));

    if (created == true) {
      _loadProducts();
    }
  }

  Future<void> _openDetail(Product product) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ProductDetailScreen(productId: product.id ?? 0),
      ),
    );

    if (changed == true) {
      _loadProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (_isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_errorMessage != null) {
      body = AppErrorView(message: _errorMessage!, onRetry: _loadProducts);
    } else {
      body = LayoutBuilder(
        builder: (context, constraints) {
          final columns = _gridColumnsForWidth(constraints.maxWidth);
          return RefreshIndicator(
            onRefresh: _loadProducts,
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.64,
              ),
              itemBuilder: (context, index) {
                final product = _products[index];
                return ProductCard(
                  product: product,
                  onTap: () => _openDetail(product),
                );
              },
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Tienda - Fake Store API')),
      body: body,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreateForm,
        icon: const Icon(Icons.add),
        label: const Text('Crear producto'),
      ),
    );
  }
}
