import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductInfo extends StatelessWidget {
  final Product product;

  const ProductInfo({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Text(
          product.category,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
        ),
        const SizedBox(height: 8),
        Text(
          product.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        _buildStatsRow(context),
      ],
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Row(
      children: [
        Chip(
          label: Text('\$${product.price.toStringAsFixed(0)}'),
          backgroundColor: Colors.blue.shade50,
          visualDensity: VisualDensity.compact,
        ),
        const SizedBox(width: 8),
        Chip(
          label: Text(product.rating.toStringAsFixed(1)),
          avatar: const Icon(Icons.star, size: 16, color: Colors.orange),
          backgroundColor: Colors.orange.shade50,
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}
