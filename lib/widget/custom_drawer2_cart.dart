
// class CustomDrawer2Cart extends StatefulWidget {
//   const CustomDrawer2Cart({super.key});

//   @override
//   State<CustomDrawer2Cart> createState() => _CustomDrawer2CartState();
// }

// class _CustomDrawer2CartState extends State<CustomDrawer2Cart> {
//   Future<List<CartFood>> getCartItems() async {
//     return await CartStorage().getCart();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: context.locale.languageCode == 'en'
//           ? Alignment.centerRight
//           : Alignment.centerLeft,

//       child: Material(
//         type: MaterialType.transparency,
//         child: Container(
//           clipBehavior: Clip.antiAlias,
//           // width: MediaQuery.of(context).size.width * 0.7,
//           decoration: BoxDecoration(
//             color: seconderyColor,
//             borderRadius: context.locale.languageCode == 'en'
//                 ? BorderRadius.only(
//                     topRight: Radius.circular(60),
//                     bottomRight: Radius.circular(60),
//                   )
//                 : BorderRadius.only(
//                     topLeft: Radius.circular(60),
//                     bottomLeft: Radius.circular(60),
//                   ),
//           ),
//           child: AnimatedSwitcher(
//             duration: Duration(milliseconds: 300),

//             child: buildEmptyDrawer(context),
//           ),
//         ),
//       ),
//     );
//   }
// // FutureBuilder<List<CartFood>> getCartItems() async {
  
// //   return await CartStorage().getCart();
// // // }
// //  getCartItems() async {
// //     final items = await CartStorage().getCart();
// //     return FutureBuilder<List<CartFood>>(
// //       future: Future.value(items),
// //       builder: (context, snapshot) {
// //         if (snapshot.connectionState == ConnectionState.waiting) {
// //           return Center(child: CircularProgressIndicator());
// //         }

// //         if (!snapshot.hasData || snapshot.data!.isEmpty) {
// //           return Column(
// //             children: [
// //               SizedBox(height: 60),
// //               Text("Cart", style: TextStyle(color: cardColor)),
// //               SizedBox(height: 20),
// //               Text("The cart is empty", style: TextStyle(color: cardColor)),
// //             ],
// //           );
// //         }

// //         final cartItems = snapshot.data!;

// //         return Column(
// //           children: [
// //             SizedBox(height: 60),

// //             Text(
// //               "You have ${cartItems.length} items",
// //               style: TextStyle(color: cardColor),
// //             ),

// //             Expanded(
// //               child: ListView.builder(
// //                 itemCount: cartItems.length,
// //                 itemBuilder: (context, index) {
// //                   final item = cartItems[index];

// //                   return ListTile(
// //                     title: Text(item.name),
// //                     subtitle: Text(
// //                       "السعر: ${item.price} | الكمية: ${item.quantity}",
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }

// Drawer buildEmptyDrawer(BuildContext context) {
//   return Drawer(
//     backgroundColor: seconderyColor,
//     child: FutureBuilder<List<CartFood>>(
//       future: getCartItems(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }

//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return Column(
//             children: [
//               SizedBox(height: 60),
//               Text("Cart", style: TextStyle(color: cardColor)),
//               SizedBox(height: 20),
//               Text("The cart is empty", style: TextStyle(color: cardColor)),
//             ],
//           );
//         }

//         final cartItems = snapshot.data!;

//         return Column(
//           children: [
//             SizedBox(height: 60),

//             Text(
//               "You have ${cartItems.length} items",
//               style: TextStyle(color: cardColor),
//             ),

//             Expanded(
//               child: ListView.builder(
//                 itemCount: cartItems.length,
//                 itemBuilder: (context, index) {
//                   final item = cartItems[index];

//                   return ListTile(
//                     title: Text(item.name),
//                     subtitle: Text(
//                       "السعر: ${item.price} | الكمية: ${item.quantity}",
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         );
//       },
//     ),
//   );
// }
//   }

