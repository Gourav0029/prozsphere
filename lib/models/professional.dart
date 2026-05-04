class Professional {
  final String id;
  final String name;
  final String title;
  final double rating;
  final int reviews;

  Professional({
    required this.id,
    required this.name,
    required this.title,
    required this.rating,
    required this.reviews,
  });

  factory Professional.fromMap(Map<String, dynamic> map) {
    return Professional(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      title: map['title'] ?? '',
      rating: map['rating']?.toDouble() ?? 0.0,
      reviews: map['reviews']?.toInt() ?? 0,
    );
  }
}
