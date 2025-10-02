// import 'package:flutter/material.dart';
// import '../../localDatabase/GlowSafeAdminDB.dart';
// import '../../models/product.dart';
// import '../../widgets/productCard.dart';
// import 'wishlist.dart';
//
//
// class ProductsPage extends StatefulWidget {
//   final String category;
//
//   const ProductsPage({super.key, required this.category});
//
//   @override
//   State<ProductsPage> createState() => _ProductsPageState();
// }
//
// class _ProductsPageState extends State<ProductsPage> {
//   final GlowSafeAdminDB dbHelper = GlowSafeAdminDB();
//   List<Product> products = [];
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
//       await refreshProducts();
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
//   Future<void> refreshProducts() async {
//     try {
//       List<Map<String, dynamic>> data = await dbHelper.showFilterdProducts(
//         category: widget.category,
//       );
//
//       List<Product> productList = data.map((e) {
//         return Product(
//           id: e['id']?? "",
//           name: e['name']?? "",
//           img: e['img']?? "",
//           WhyToUse: e['WhyToUse']?? "",
//           HowToUse: e['HowToUse']?? "",
//           Warnings: e['Warnings']?? "",
//           ingredients: e['ingredients']?? "",
//           category: e['category']?? "",
//         );
//       }).toList();
//
//       setState(() {
//         products = productList;
//
//         errorMessage = null;
//       });
//       print("Products refreshed: ${products.length} users found");
//     } catch (e) {
//       print("Error refreshing Product: $e");
//       setState(() {
//         errorMessage = "خطأ في تحديث قائمة المنتجات";
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFDEEEB),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFFDEEEB),
//         title: Text(
//           widget.category,
//           style: const TextStyle(
//             color: Color(0xFF6D4C41),
//             fontWeight: FontWeight.w900,
//             fontFamily: "englishFont",
//             fontSize: 22,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.favorite, color: Color(0xFF6D4C41)),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => Wishlist()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: products.isEmpty
//           ? const Center(
//         child: Text(
//           "لا توجد منتجات في هذه الفئة",
//           style: TextStyle(
//             fontFamily: "arabicFont",
//             fontSize: 18,
//             color: Color(0xFF6D4C41),
//           ),
//         ),
//       )
//           : Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: GridView.builder(
//           physics: const BouncingScrollPhysics(),
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 12,
//             mainAxisSpacing: 12,
//             childAspectRatio: 0.75,
//           ),
//           itemCount: products.length,
//           itemBuilder: (context, index) {
//             var product = products[index];
//
//             return ProductCard(product: product);
//           },
//         ),
//       ),
//     );
//   }
// }
