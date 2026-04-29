// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';


class SnackModel {
  
  final String name;
  final String title;
  final String description;
  final String imageUrl;
  final String priceTotal;
  final String text1;
  final String text2;
  final String text3;
  final String text4;
  final int quantity;
  final String price1;
  final String price2;
  final String price3;
  final String price4;

  SnackModel({
    required this.name,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.priceTotal,
    required this.text1,
    required this.text2,
    required this.text3,
    required this.text4,
    required this.quantity,
    required this.price1,
    required this.price2,
    required this.price3,
    required this.price4,
  });

  SnackModel copyWith({
    String? name,
    String? title,
    String? description,
    String? imageUrl,
    String? priceTotal,
    String? text1,
    String? text2,
    String? text3,
    String? text4,
    int? quantity,
    String? price1,
    String? price2,
    String? price3,
    String? price4,
  }) {
    return SnackModel(
      name: name ?? this.name,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      priceTotal: priceTotal ?? this.priceTotal,
      text1: text1 ?? this.text1,
      text2: text2 ?? this.text2,
      text3: text3 ?? this.text3,
      text4: text4 ?? this.text4,
      quantity: quantity ?? this.quantity,
      price1: price1 ?? this.price1,
      price2: price2 ?? this.price2,
      price3: price3 ?? this.price3,
      price4: price4 ?? this.price4,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'priceTotal': priceTotal,
      'text1': text1,
      'text2': text2,
      'text3': text3,
      'text4': text4,
      'quantity': quantity,
      'price1': price1,
      'price2': price2,
      'price3': price3,
      'price4': price4,
    };
  }

  factory SnackModel.fromMap(Map<String, dynamic> map) {
    return SnackModel(
      name: map['name'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      imageUrl: map['imageUrl'] as String,
      priceTotal: map['priceTotal'] as String,
      text1: map['text1'] as String,
      text2: map['text2'] as String,
      text3: map['text3'] as String,
      text4: map['text4'] as String,
      quantity: map['quantity'] as int,
      price1: map['price1'] as String,
      price2: map['price2'] as String,
      price3: map['price3'] as String,
      price4: map['price4'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SnackModel.fromJson(String source) => SnackModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SnackModel(name: $name, title: $title, description: $description, imageUrl: $imageUrl, priceTotal: $priceTotal, text1: $text1, text2: $text2, text3: $text3, text4: $text4, quantity: $quantity, price1: $price1, price2: $price2, price3: $price3, price4: $price4)';
  }

  @override
  bool operator ==(covariant SnackModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.title == title &&
      other.description == description &&
      other.imageUrl == imageUrl &&
      other.priceTotal == priceTotal &&
      other.text1 == text1 &&
      other.text2 == text2 &&
      other.text3 == text3 &&
      other.text4 == text4 &&
      other.quantity == quantity &&
      other.price1 == price1 &&
      other.price2 == price2 &&
      other.price3 == price3 &&
      other.price4 == price4;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      title.hashCode ^
      description.hashCode ^
      imageUrl.hashCode ^
      priceTotal.hashCode ^
      text1.hashCode ^
      text2.hashCode ^
      text3.hashCode ^
      text4.hashCode ^
      quantity.hashCode ^
      price1.hashCode ^
      price2.hashCode ^
      price3.hashCode ^
      price4.hashCode;
  }
}
