class Donut {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final String category;
  final double rating;
  bool isFavorite;

  Donut({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.category,
    required this.rating,
    required this.isFavorite,
  });

  factory Donut.fromJson(Map<String, dynamic> json) {
    return Donut(
      id: json['id'],
      title: json['title'],
      price: json['price'].toDouble(),
      description: json['description'],
      image: json['image'],
      category: json['category'],
      rating: json['rating'].toDouble(),
      isFavorite: false,
    );
  }

  Map<String, dynamic> toJson() {
  return {
    "id": id,
    "title": title,
    "price": price,
    "description": description,
    "image": image,
    "category": category,
    "rating": rating,
  };
}
}