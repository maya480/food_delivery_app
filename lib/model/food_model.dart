// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CategoryModel {
  String rating;
  String name;
  String category;
  final String image;
  String price;
  String images;
  String title;

  CategoryModel({
    required this.rating,
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.images,
    required this.title,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      rating: json['rating'],
      name: json['name'],
      category: json['category'],
      image: json['image'],
      price: (json['price'] as num?)!.toString(),
      images: '', title: '',
    );
  }

  CategoryModel copyWith({
    String? rating,
    String? name,
    String? category,
    String? image,
    String? price,
    String? images,
    String? title,
  }) {
    return CategoryModel(
      rating: rating ?? this.rating,
      name: name ?? this.name,
      category: category ?? this.category,
      image: image ?? this.image,
      price: price ?? this.price,
      images: images ?? this.images,
      title: title ?? this.title,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rating': rating,
      'name': name,
      'category': category,
      'image': image,
      'price': price,
      'images': images,
      'title': title,
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      rating: map['rating'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      image: map['image'] as String,
      price: map['price'] as String,
      images: map['images'] as String,
      title: map['title'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoryModel.fromJsonString(String source) => CategoryModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CategoryModel(rating: $rating, name: $name, category: $category, image: $image, price: $price, images: $images, title: $title)';
  }

  @override
  bool operator ==(covariant CategoryModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.rating == rating &&
      other.name == name &&
      other.category == category &&
      other.image == image &&
      other.price == price &&
      other.images == images &&
      other.title == title;
  }

  @override
  int get hashCode {
    return rating.hashCode ^
      name.hashCode ^
      category.hashCode ^
      image.hashCode ^
      price.hashCode ^
      images.hashCode ^
      title.hashCode;
  }
}
