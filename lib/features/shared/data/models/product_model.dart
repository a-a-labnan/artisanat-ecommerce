class ProductModel {
  final String? id;
  final String? name;
  final String? description;
  final String? image;
  final String? price;
  final String? stock;
  final String? rating;
  final String? categoryId;
  final String? brandId;

  ProductModel({
    this.id,
    this.name,
    this.description,
    this.image,
    this.price,
    this.stock,
    this.rating,
    this.categoryId,
    this.brandId,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: json['price']?.toString(),
      stock: json['stock']?.toString(),
      rating: json['rating']?.toString(),
      categoryId: json['category_id'],
      brandId: json['brand_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'image': image,
      'price': price,
      'stock': stock,
      'rating': rating,
      'category_id': categoryId,
      'brand_id': brandId,
    };
  }
}
