import 'package:food_delivery/model/cart_food.dart';

List<CartFood> food = [
  CartFood(
    name: 'Strawberry Shake',
    price: 20.00,
    image: 'assets/image/Rectangle 140.png',
    image2: 'assets/image/regt2 (1).png',
    quantity: 1,
    date: '${DateTime.now()}',
    id: 0,
    isAddedToCart: false,
  ),
  CartFood(
    name: 'Broccoli Lasagna',
    price: 12.00,
    image: 'assets/image/Rectangle 135.png',
    quantity: 1,
    date: '${DateTime.now()}\n',
    id: 1,
    isAddedToCart: false,
    image2: 'assets/image/regt.png',
  ),
];
