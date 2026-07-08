import 'package:bagapp/features/favorites/presentation/favorites_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({
    required this.productId,
    this.size = 20,
    this.backgroundColor = Colors.white,
    this.filled = false,
    this.showSnackBar = true,
    super.key,
  });

  final int productId;
  final double size;
  final Color backgroundColor;
  final bool filled;
  final bool showSnackBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(productId));

    void onTap() {
      ref.read(favoritesProvider.notifier).toggleFavorite(productId);
      if (showSnackBar) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isFavorite ? 'Removido de favoritos' : 'Agregado a favoritos',
            ),
            duration: const Duration(seconds: 1),
          ),
        );
      }
    }

    final icon = Icon(
      isFavorite ? Icons.favorite_rounded : Icons.favorite_outline,
      color: Colors.red,
    );

    if (filled) {
      return IconButton.filled(
        onPressed: onTap,
        icon: icon,
        style: IconButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          visualDensity: VisualDensity.compact,
        ),
      );
    }

    return IconButton(
      onPressed: onTap,
      icon: icon,
      style: IconButton.styleFrom(
        backgroundColor: backgroundColor.withValues(alpha: 0.9),
      ),
      iconSize: size,
      padding: const EdgeInsets.all(4),
      constraints: const BoxConstraints(),
    );
  }
}
