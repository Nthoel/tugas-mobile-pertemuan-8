import 'package:flutter/material.dart';

class ProductThumbnail extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;

  const ProductThumbnail({
    super.key,
    required this.imageUrl,
    this.width = 96,
    this.height = 96,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            child: const Icon(Icons.image_not_supported, size: 32),
          );
        },
      ),
    );
  }
}
