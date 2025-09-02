class Model {
  final num id;
  final String title;
  final String description;
  final String category;
  final num price;
  final num discountPercentage;
  final num rating;
  final num stock;
  final List<dynamic> tags;
  final String? brand;
  final String? sku;
  final num? weight;
  final Map<String, dynamic>? dimensions;
  final String? warrantyInformation;
  final String? shippingInformation;
  final String? availabilityStatus;
  final List<dynamic>? reviews;
  final String? returnPolicy;
  final num? minimumOrderQuantity;
  final Map<String, dynamic>? meta;
  final String? barcode;
  final String? qrCode;
  final List<String> images;
  final String thumbnail;

  Model({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    this.brand,
    this.sku,
    this.weight,
    this.dimensions,
    this.warrantyInformation,
    this.shippingInformation,
    this.availabilityStatus,
    this.reviews,
    this.returnPolicy,
    this.minimumOrderQuantity,
    this.meta,
    this.barcode,
    this.qrCode,
    required this.images,
    required this.thumbnail,
  });

  factory Model.fromJson(Map<String, dynamic> json) {
    return Model(
      id: json['id'],
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      category: json['category'] ?? "",
      price: json['price'] ?? 0,
      discountPercentage: json['discountPercentage'] ?? 0,
      rating: json['rating'] ?? 0,
      stock: json['stock'] ?? 0,
      tags: List<dynamic>.from(json['tags'] ?? []),
      brand: json['brand'],
      sku: json['sku'],
      weight: json['weight'],
      dimensions: json['dimensions'],
      warrantyInformation: json['warrantyInformation'],
      shippingInformation: json['shippingInformation'],
      availabilityStatus: json['availabilityStatus'],
      reviews: json['reviews'],
      returnPolicy: json['returnPolicy'],
      minimumOrderQuantity: json['minimumOrderQuantity'],
      meta: json['meta'],
      barcode: json['barcode'],
      qrCode: json['qrCode'],
      images: List<String>.from(json['images'] ?? []),
      thumbnail: json['thumbnail'] ?? "",
    );
  }
}


// class Model {
//   final String title;
//   final String image;
//   final String category;
//   final num price;
  

//   Model({
//     required this.title,
//     required this.image,
//     required this.category,
//     required this.price,
    
//   });

//   factory Model.fromJson(Map<String, dynamic> json) {
//     return Model(
//       title: json['title'],
//       image: json['image'],
//       category: json['category'],
//       price: json['price'],
     
//     );
//   }




// }
