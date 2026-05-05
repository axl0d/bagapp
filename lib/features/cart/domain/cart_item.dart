class CartItem {
  const CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    this.quantity = 1,
  });

  final int id;
  final String title;
  final double price;
  final String image;
  final int quantity;

  CartItem copyWith({int? quantity}) => CartItem(
    id: id,
    title: title,
    price: price,
    image: image,
    quantity: quantity ?? this.quantity,
  );
}
