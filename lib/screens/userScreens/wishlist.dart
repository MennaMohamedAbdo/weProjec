import 'package:flutter/material.dart';


import '../../localDatabase/GlowSafeAdminDB.dart';
import '../../models/wishlistManager.dart';

class Wishlist extends StatefulWidget {
  const Wishlist({super.key});

  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  final GlowSafeAdminDB dbHelper = GlowSafeAdminDB();
  List<WishlistClass> wishList = [];

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    initDB();
  }

  Future<void> initDB() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      await dbHelper.createTable();
      print("Database initialized successfully");
      await refreshWishlist();
    } catch (e) {
      print("Database initialization error: $e");
      setState(() {
        errorMessage = "خطأ في تهيئة قاعدة البيانات: $e";
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> refreshWishlist() async {
    try {
      List<Map<String, dynamic>> data = await dbHelper.showWishlist();

      List<WishlistClass> wishListItems = data.map((e) {
        return WishlistClass(name: e['name'] ?? '', image: e['image'] ?? "");
      }).toList();

      setState(() {
        wishList = wishListItems;
        errorMessage = null;
      });

      WishlistManager.clearWishlist();
      for (var item in wishListItems) {
        WishlistManager.addItem(item);
      }
      print("wishlist refreshed: ${wishList.length} wishlisted items found");
    } catch (e) {
      print("Error refreshing wishlist: $e");
      setState(() {
        errorMessage = "خطأ في تحديث قائمة المنتجات";
      });
    }
  }

  Future<void> _removeWishlist({required String name}) async {
    try {
      await dbHelper.deleteWishlist(name);
      await refreshWishlist();
    } catch (e) {
      print("Error removing wishlist item: $e");
      setState(() {
        errorMessage = "خطأ في حذف العنصر";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFDEEEB),
        title: Text(
          "المفضلة",
          style: TextStyle(
            color: Color(0xFF6D4C41),
            fontSize: 20,
            fontFamily: 'tajawal',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        color: Color(0xFFFDEEEB),
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : errorMessage != null
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                errorMessage!,
                style: TextStyle(fontFamily: 'tajawal'),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: initDB,
                child: Text(
                  "إعادة المحاولة",
                  style: TextStyle(fontFamily: 'tajawal'),
                ),
              ),
            ],
          ),
        )
            : ValueListenableBuilder<List<WishlistClass>>(
          valueListenable: WishlistManager.wishlistNotifier,
          builder: (context, wishlistItems, child) {
            return Column(
              children: [
                Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "صورة المنتج",
                        style: TextStyle(
                          color: Color(0xFF6D4C41),
                          fontSize: 15,
                          fontFamily: 'tajawal',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "اسم المنتج",
                        style: TextStyle(
                          color: Color(0xFF6D4C41),
                          fontSize: 15,
                          fontFamily: 'tajawal',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                Expanded(
                  child: wishlistItems.isEmpty
                      ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(
                        "قائمة المفضلة فارغة",
                        style: TextStyle(
                          color: Color(0xFF6D4C41),
                          fontSize: 16,
                          fontFamily: 'tajawal',
                        ),
                      ),
                    ),
                  )
                      : ListView.separated(
                    itemCount: wishlistItems.length,
                    separatorBuilder: (context, index) =>
                        Divider(thickness: 1, height: 1),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 8,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.close,
                                size: 23,
                                color: Color(0xFFD29CA3),
                              ),
                              onPressed: () {
                                _removeWishlist(
                                  name: wishlistItems[index].name,
                                );
                              },
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 17,
                                ),
                                child: SizedBox(
                                  height: 150,
                                  child: CircleAvatar(
                                    backgroundImage: AssetImage(
                                      wishlistItems[index].image,
                                    ),
                                    radius: 40,
                                    onBackgroundImageError:
                                        (exception, stackTrace) {
                                      print(
                                        "Image loading error: $exception",
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 50),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  right: 16,
                                ),
                                child: Text(
                                  wishlistItems[index].name,
                                  style: TextStyle(
                                    color: Color(0xFF3E2723),
                                    fontSize: 15,
                                    fontFamily: 'tajawal',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
