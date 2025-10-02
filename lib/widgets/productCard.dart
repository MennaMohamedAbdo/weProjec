// import 'package:flutter/material.dart';
// import '../localDatabase/GlowSafeAdminDB.dart';
// import '../models/product.dart';
// import '../models/wishlistManager.dart';
//
// import '../screens/userScreens/productDetails.dart';
// class ProductCard extends StatefulWidget {
//   final Product product;
//
//   const ProductCard({super.key, required this.product});
//
//   @override
//   State<ProductCard> createState() => _ProductCardState();
// }
//
// class _ProductCardState extends State<ProductCard> {
//   @override
//   final GlowSafeAdminDB dbHelper = GlowSafeAdminDB();
//   List<WishlistClass> wishList = [];
//
//   bool isLoading = true;
//   String? errorMessage;
//   @override
//   void initState() {
//     super.initState();
//     initDB();
//   }
//
//   Future<void> initDB() async {
//     try {
//       setState(() {
//         isLoading = true;
//         errorMessage = null;
//       });
//
//       await dbHelper.createTable();
//       print("Database initialized successfully");
//       await refreshWishlist();
//     } catch (e) {
//       print("Database initialization error: $e");
//       setState(() {
//         errorMessage = "خطأ في تهيئة قاعدة البيانات: $e";
//       });
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }
//
//   Future<void> refreshWishlist() async {
//     try {
//       List<Map<String, dynamic>> data = await dbHelper.showWishlist();
//
//       List<WishlistClass> WishListItems = data.map((e) {
//         return WishlistClass(
//
//             name: e['name'],
//             image: e['image']
//         );
//       }).toList();
//
//       setState(() {
//         wishList = WishListItems;
//
//         errorMessage = null;
//       });
//       print("Products refreshed: ${wishList.length} users found");
//     } catch (e) {
//       print("Error refreshing Product: $e");
//       setState(() {
//         errorMessage = "خطأ في تحديث قائمة المنتجات";
//       });
//     }
//   }
//
//   void _addWishlist() {
//
//     setState(() {
//       dbHelper.insertWishlist(name: widget.product.name, Img: widget.product.img);
//
//       refreshWishlist();
//     });
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ProductDetails(product: widget.product),
//           ),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: const Color(0xFFF9E4DC),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircleAvatar(
//               backgroundImage: AssetImage(widget.product.img),
//               radius: 40,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               widget.product.name,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: Color(0xFF6D4C41),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 14,
//                 fontFamily: "arabicFont",
//               ),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//             ValueListenableBuilder<List<WishlistClass>>(
//               valueListenable: WishlistManager.wishlistNotifier,
//               builder: (context, wishlistItems, child) {
//                 bool isFav = WishlistManager.isInWishlist(widget.product.name);
//
//                 return IconButton(
//                   icon: Icon(
//                     Icons.favorite,
//                     color: isFav ? const Color(0xFF6D4C41) : const Color(0xFFD29CA3),
//                   ),
//                   onPressed: () {
//                     final item = WishlistClass(
//                       name: widget.product.name,
//                       image: widget.product.img,
//                     );
//
//                     if (isFav) {
//                       WishlistManager.removeItem(item);
//
//                     } else {
//                       refreshWishlist();
//                       _addWishlist();
//                       WishlistManager.addItem(item);
//                       // dbHelper.insertWishlist(name: widget.product.name, Img: widget.product.img);
//                     }
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }