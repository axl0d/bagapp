import 'package:flutter/material.dart';

class Review {
  const Review({
    required this.id,
    required this.productName,
    required this.rating,
    required this.comment,
    required this.userName,
    required this.reviewDate,
    required this.helpful,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] as int,
      productName: json['productName'] as String,
      rating: json['rating'] as int,
      comment: json['comment'] as String,
      userName: json['userName'] as String,
      reviewDate: DateTime.parse(json['reviewDate'] as String),
      helpful: json['helpful'] as int,
    );
  }

  final int id;
  final String productName;
  final int rating;
  final String comment;
  final String userName;
  final DateTime reviewDate;
  final int helpful;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productName': productName,
      'rating': rating,
      'comment': comment,
      'userName': userName,
      'reviewDate': reviewDate.toIso8601String(),
      'helpful': helpful,
    };
  }
}

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  List<Review> reviews = [];
  bool isLoading = false;
  String? errorMessage;
  int sortOption = 0; // 0: newest, 1: highest rated, 2: most helpful
  TextEditingController commentController = TextEditingController();
  int selectedRating = 5;
  bool showReviewForm = false;

  @override
  Future<void> initState() async {
    super.initState();
    await _loadReviews();
  }

  Future<void> _loadReviews() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      await Future<void>.delayed(const Duration(seconds: 1));

      final mockReviews = [
        Review(
          id: 1,
          productName: 'Laptop',
          rating: 5,
          comment:
              'Excelente producto, llegó en buen estado y funciona perfectamente',
          userName: 'Juan P.',
          reviewDate: DateTime.now().subtract(const Duration(days: 20)),
          helpful: 45,
        ),
        Review(
          id: 2,
          productName: 'Laptop',
          rating: 4,
          comment: 'Buena calidad, aunque el envío tardó más de lo esperado',
          userName: 'María G.',
          reviewDate: DateTime.now().subtract(const Duration(days: 15)),
          helpful: 23,
        ),
        Review(
          id: 3,
          productName: 'Mouse',
          rating: 3,
          comment: 'Es aceptable pero podría ser más cómodo',
          userName: 'Carlos L.',
          reviewDate: DateTime.now().subtract(const Duration(days: 10)),
          helpful: 12,
        ),
        Review(
          id: 4,
          productName: 'Keyboard',
          rating: 5,
          comment: 'Teclas muy cómodas, excelente para programar',
          userName: 'Ana R.',
          reviewDate: DateTime.now().subtract(const Duration(days: 5)),
          helpful: 67,
        ),
        Review(
          id: 5,
          productName: 'Monitor',
          rating: 4,
          comment: 'Pantalla de buena calidad, colores precisos',
          userName: 'Roberto F.',
          reviewDate: DateTime.now().subtract(const Duration(days: 3)),
          helpful: 34,
        ),
      ];

      setState(() {
        reviews = mockReviews;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Error cargando reseñas: $e';
        isLoading = false;
      });
    }
  }

  List<Review> _getSortedReviews() {
    List<Review> sorted = List.from(reviews);

    switch (sortOption) {
      case 0:
        sorted.sort((a, b) => b.reviewDate.compareTo(a.reviewDate));
      case 1:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
      case 2:
        sorted.sort((a, b) => b.helpful.compareTo(a.helpful));
    }

    return sorted;
  }

  void _submitReview() {
    if (commentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor escribe un comentario')),
      );
      return;
    }

    final newReview = Review(
      id: reviews.length + 1,
      productName: 'Producto',
      rating: selectedRating,
      comment: commentController.text,
      userName: 'Usuario Anónimo',
      reviewDate: DateTime.now(),
      helpful: 0,
    );

    setState(() {
      reviews.add(newReview);
      commentController.clear();
      selectedRating = 5;
      showReviewForm = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reseña publicada exitosamente')),
    );
  }

  void _markHelpful(int reviewId) {
    setState(() {
      final index = reviews.indexWhere((r) => r.id == reviewId);
      if (index != -1) {
        reviews[index] = Review(
          id: reviews[index].id,
          productName: reviews[index].productName,
          rating: reviews[index].rating,
          comment: reviews[index].comment,
          userName: reviews[index].userName,
          reviewDate: reviews[index].reviewDate,
          helpful: reviews[index].helpful + 1,
        );
      }
    });
  }

  double _getAverageRating() {
    if (reviews.isEmpty) return 0;
    return reviews.fold(0, (sum, review) => sum + review.rating) /
        reviews.length;
  }

  @override
  Widget build(BuildContext context) {
    final sortedReviews = _getSortedReviews();
    final avgRating = _getAverageRating();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reseñas y Calificaciones'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadReviews,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    color: Colors.grey[100],
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              avgRating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepOrangeAccent,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: List.generate(
                                    5,
                                    (index) => Icon(
                                      Icons.star,
                                      color: index < avgRating.toInt()
                                          ? Colors.deepOrangeAccent
                                          : Colors.grey,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${reviews.length} reseñas',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              showReviewForm = !showReviewForm;
                            });
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Escribir una reseña'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrangeAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (showReviewForm) ...[
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tu Calificación',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: List.generate(
                                  5,
                                  (index) => GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedRating = index + 1;
                                      });
                                    },
                                    child: Icon(
                                      Icons.star,
                                      color: index < selectedRating
                                          ? Colors.deepOrangeAccent
                                          : Colors.grey,
                                      size: 32,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Tu Comentario',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: commentController,
                                maxLines: 4,
                                decoration: InputDecoration(
                                  hintText: 'Comparte tu experiencia...',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        showReviewForm = false;
                                        commentController.clear();
                                        selectedRating = 5;
                                      });
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey,
                                    ),
                                    child: const Text('Cancelar'),
                                  ),
                                  ElevatedButton(
                                    onPressed: _submitReview,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.deepOrangeAccent,
                                    ),
                                    child: const Text('Publicar'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        const Text('Ordenar por: '),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButton<int>(
                            value: sortOption,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                value: 0,
                                child: Text('Más reciente'),
                              ),
                              DropdownMenuItem(
                                value: 1,
                                child: Text('Mayor calificación'),
                              ),
                              DropdownMenuItem(
                                value: 2,
                                child: Text('Más útiles'),
                              ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                sortOption = value ?? 0;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: sortedReviews.length,
                    itemBuilder: (context, index) {
                      final review = sortedReviews[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          review.userName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Row(
                                          children: List.generate(
                                            5,
                                            (i) => Icon(
                                              Icons.star,
                                              color: i < review.rating
                                                  ? Colors.deepOrangeAccent
                                                  : Colors.grey,
                                              size: 16,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${review.reviewDate.day}/${review.reviewDate.month}/${review.reviewDate.year}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                review.comment,
                                style: const TextStyle(fontSize: 14),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      _markHelpful(review.id);
                                    },
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.thumb_up_outlined,
                                          size: 16,
                                          color: Colors.grey,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${review.helpful}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Text(
                                    review.productName,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.deepOrangeAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
    );
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }
}
