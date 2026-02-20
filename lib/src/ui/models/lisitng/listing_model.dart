class ListingModel {
  final String id;
  final String title;
  final String subTitle;
  final String description;
  final double rating;
  final double price;
  final String imageUrl;

  ListingModel({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.rating,
    required this.price,
    required this.imageUrl,
  });

  factory ListingModel.fromJSON(Map<String, dynamic> json, String id) {
    return ListingModel(
      id: id,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      subTitle: json['subTitle'] ?? '',
    );
  }
}
