class LaModel {
  final String name;
  final String image;
  final num price;
  final String description;

  LaModel({
    required this.name,
    required this.image,
    required this.price,
    required this.description,
  });

  factory LaModel.fromJson(Map<String, dynamic> json) {
    return LaModel(
      name: json['name'] as String? ?? '',
      image: json['image'] as String? ?? '',
      price: json['price'] ?? 0,
      description: json['description'] as String? ?? '',
    );
  }


}