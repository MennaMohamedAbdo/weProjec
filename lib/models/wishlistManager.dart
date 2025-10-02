import 'package:flutter/foundation.dart';

import '../localDatabase/GlowSafeAdminDB.dart';
class WishlistClass {


  final String name;
  final String image;

  WishlistClass({required this.name, required this.image});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is WishlistClass &&
              runtimeType == other.runtimeType &&
              name == other.name;

  @override
  int get hashCode => name.hashCode;
}
final GlowSafeAdminDB dbHelper = GlowSafeAdminDB();

class WishlistManager {
  static final ValueNotifier<List<WishlistClass>> _wishlistNotifier =
  ValueNotifier<List<WishlistClass>>([]);

  static ValueNotifier<List<WishlistClass>> get wishlistNotifier => _wishlistNotifier;

  static List<WishlistClass> get wishlist => _wishlistNotifier.value;

  static void addItem(WishlistClass item) {


    if (!_wishlistNotifier.value.any((element) => element.name == item.name)) {
      dbHelper.insertWishlist(name: item.name, Img: item.image);
      _wishlistNotifier.value = [..._wishlistNotifier.value, item];
    }


  }

  static void removeItem(WishlistClass item) {
    _wishlistNotifier.value =
        _wishlistNotifier.value.where((element) => element.name != item.name).toList();
    dbHelper.deleteWishlist(item.name);
  }

  static bool isInWishlist(String productName) {
    return _wishlistNotifier.value.any((item) => item.name == productName);
  }

  static void clearWishlist() {
    _wishlistNotifier.value = [];
  }
}