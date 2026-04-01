// ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:convert';

class Favourite {
  final int id;
  final String name;
  final String image;
  bool isFavourite;
  Favourite({
    required this.id,
    required this.name,
    required this.image,
    required this.isFavourite,
  });


 

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'image': image,
      'isFavourite': isFavourite,
    };
  }

  factory Favourite.fromMap(Map<String, dynamic> map) {
    return Favourite(
      id: map['id'] as int,
      name: map['name'] as String,
      image: map['image'] as String,
      isFavourite: map['isFavourite'] ?? false,
    );
  }



}
