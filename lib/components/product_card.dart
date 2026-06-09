import 'package:flutter/material.dart';

import '../models/product.dart';
import '../pages/product_detail_page.dart';
import 'favorite_button.dart';
import 'product_info.dart';
import 'product_thumbnail.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailPage(product: product),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductThumbnail(imageUrl: product.thumbnail),
              const SizedBox(width: 12),
              Expanded(child: ProductInfo(product: product)),
              FavoriteButton(product: product),
            ],
          ),
        ),
      ),
    );
  }
}
