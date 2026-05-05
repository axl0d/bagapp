import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/cart_item.dart';

class CartState {
  final List<CartItem> items;
  final double total;
  final int itemCount;

  const CartState({
    required this.items,
    required this.total,
    required this.itemCount,
  });

  factory CartState.empty() =>
      const CartState(items: [], total: 0, itemCount: 0);

  factory CartState.fromItems(List<CartItem> items) => CartState(
    items: items,
    total: items.fold(0, (sum, e) => sum + e.price * e.quantity),
    itemCount: items.fold(0, (sum, e) => sum + e.quantity),
  );
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(CartState.empty());

  void addItem(CartItem item) {
    final index = state.items.indexWhere((e) => e.id == item.id);
    final updated = index >= 0
        ? [
            for (final e in state.items)
              if (e.id == item.id) e.copyWith(quantity: e.quantity + 1) else e,
          ]
        : [...state.items, item];

    state = CartState.fromItems(updated);
  }

  void removeItem(int id) {
    state = CartState.fromItems(state.items.where((e) => e.id != id).toList());
  }

  void decrementItem(int id) {
    final item = state.items.firstWhere((e) => e.id == id);
    if (item.quantity <= 1) {
      removeItem(id);
    } else {
      state = CartState.fromItems([
        for (final e in state.items)
          if (e.id == id) e.copyWith(quantity: e.quantity - 1) else e,
      ]);
    }
  }

  void clear() {
    state = CartState.empty();
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
