class Movie {
  final String id;
  final String title;
  final String description;
  final String imagePath;
  final double price;

  const Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.price,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imagePath: json['imagePath'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'price': price,
    };
  }

  String get formattedPrice => '£${price.toStringAsFixed(2)}';
}
