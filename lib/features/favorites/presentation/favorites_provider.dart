import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesState {
  const FavoritesState({required this.favoriteIds});

  factory FavoritesState.empty() => const FavoritesState(favoriteIds: []);

  final List<int> favoriteIds;

  bool isFavorite(int productId) => favoriteIds.contains(productId);
}

class FavoritesNotifier extends StateNotifier<FavoritesState> {
  FavoritesNotifier() : super(FavoritesState.empty());

  void toggleFavorite(int productId) {
    final isFavorited = state.isFavorite(productId);
    final updated = isFavorited
        ? state.favoriteIds.where((id) => id != productId).toList()
        : [...state.favoriteIds, productId];

    state = FavoritesState(favoriteIds: updated);
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, FavoritesState>((ref) {
      return FavoritesNotifier();
    });
