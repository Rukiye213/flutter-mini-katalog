class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String image;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // API'ler farklı alan isimleri kullanabiliyor → toleranslı okuyalım
    final rawId = json['id'] ?? json['product_id'] ?? 0;
    final rawTitle = json['title'] ?? json['name'] ?? 'Untitled';
    final rawDesc = json['description'] ?? json['desc'] ?? '';
    final rawPrice = json['price'] ?? json['current_price'] ?? 0;
    final rawImage = json['image'] ?? json['thumbnail'] ?? json['img'] ?? '';

    return Product(
      id: (rawId is int) ? rawId : int.tryParse(rawId.toString()) ?? 0,
      title: rawTitle.toString(),
      description: rawDesc.toString(),
      price: (rawPrice is num) ? rawPrice.toDouble() : double.tryParse(rawPrice.toString()) ?? 0.0,
      image: rawImage.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'image': image,
  };
}
