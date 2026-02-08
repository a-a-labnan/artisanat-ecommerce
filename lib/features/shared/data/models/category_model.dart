class CategoryModel {
  final String? id;
  final String? name;
  final String? image;

  CategoryModel({this.id, this.name, this.image});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'],
      name: json['title'], // API returns 'title' not 'name'
      image: json['icon'], // API returns 'icon' not 'image'
    );
  }

  Map<String, dynamic> toJson() {
    return {'_id': id, 'title': name, 'icon': image};
  }
}
