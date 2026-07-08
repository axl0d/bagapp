class Favorite {
  const Favorite({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
  });

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
    id: json['id'] as int,
    title: json['title'] as String,
    price: (json['price'] as num).toDouble(),
    image: json['image'] as String,
  );

  final int id;
  final String title;
  final double price;
  final String image;
}
