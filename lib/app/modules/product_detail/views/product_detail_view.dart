import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_detail_controller.dart';
import '../../../models/product.dart';
import '../../../theme/app_theme.dart';

class ProductDetailView extends GetView<ProductDetailController> {
  final Product product;
  const ProductDetailView({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'product-${product.id}',
              child: Image.network(
                product.imageUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 22)),
                  const SizedBox(height: 8),
                  Text(product.subtitle),
                  const SizedBox(height: 8),
                  Text("Harga: Rp${product.price}",
                      style: const TextStyle(
                          color: AppTheme.brownDark,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => controller.addToCart(product),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.brownDark,
                      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 12),
                    ),
                    child: const Text("Tambah ke Keranjang"),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
