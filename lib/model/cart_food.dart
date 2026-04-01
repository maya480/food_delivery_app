// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CartFood {
  final String name;
  final double price;
  final String image;
  final int quantity;
  final String date;
  final int id;
  final String? image2;
  bool isAddedToCart;
  CartFood({
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
    required this.date,
    required this.id,
     this.image2 = '',
    required this.isAddedToCart,
  });

  CartFood copyWith({
    String? name,
    double? price,
    String? image,
    int? quantity,
    String? date,
    int? id,
    String? image2,
    bool? isAddedToCart,
  }) {
    return CartFood(
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      date: date ?? this.date,
      id: id ?? this.id,
      image2: image2 ?? this.image2,
      isAddedToCart: isAddedToCart ?? this.isAddedToCart,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'price': price,
      'image': image,
      'quantity': quantity,
      'date': date,
      'id': id,
      'image2': image2,
      'isAddedToCart': isAddedToCart,
    };
  }

  factory CartFood.fromMap(Map<String, dynamic> map) {
    return CartFood(
      name: map['name'] as String,
      price: map['price'] as double,
      image: map['image'] as String,
      quantity: map['quantity'] as int,
      date: map['date'] as String,
      id: map['id'] as int,
      image2: map['image2'] as String?,
      isAddedToCart: map['isAddedToCart'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory CartFood.fromJson(String source) =>
      CartFood.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CartFood(name: $name, price: $price, image: $image, quantity: $quantity, date: $date, id: $id, image2: $image2, isAddedToCart: $isAddedToCart)';
  }

  @override
  bool operator ==(covariant CartFood other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.price == price &&
      other.image == image &&
      other.quantity == quantity &&
      other.date == date &&
      other.id == id &&
      other.image2 == image2 &&
      other.isAddedToCart == isAddedToCart;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      price.hashCode ^
      image.hashCode ^
      quantity.hashCode ^
      date.hashCode ^
      id.hashCode ^
      image2.hashCode ^
      isAddedToCart.hashCode;
  }
}
