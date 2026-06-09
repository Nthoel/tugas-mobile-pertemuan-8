import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';

class FavoriteComponent extends StatelessWidget {
  const FavoriteComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final count = favoriteProvider.favorites.length;
    return Stack(
      children: [
        const IconButton(
          onPressed: null,
          icon: Icon(Icons.favorite, color: Colors.red),
        ),
        if (count > 0)
          Positioned(
            right: 0,
            top: 0,
            child: CircleAvatar(
              radius: 8,
              backgroundColor: Colors.red,
              child: Text(
                count.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
      ],
    );
  }
}
