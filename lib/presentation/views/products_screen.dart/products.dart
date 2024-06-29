import 'package:cms/data/data_sources/products_datasource.dart';
import 'package:cms/data/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductsPage extends StatelessWidget {
  final int productTypeId;

  ProductsPage({required this.productTypeId});

  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
      ),
      body: FutureBuilder<List<ProductDtos?>>(
        future: apiService.fetchProducts(productTypeId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            if (snapshot.error.toString().contains('Unauthorized Access')) {
              // Handle unauthorized access
              return Center(
                  child: Text('Unauthorized Access. Please log in again.'));
            } else {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No products found'));
          }

          final products = snapshot.data!;
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ListTile(
                title: Text(product?.productName ?? 'Unknown Product'),
                subtitle: Text(product?.description ?? ""),
              );
            },
          );
        },
      ),
    );
  }
}
