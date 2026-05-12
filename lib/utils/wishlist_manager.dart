import 'package:flutter/material.dart';
import '../models/sareeitem_model.dart';

class WishlistManager {
  static final WishlistManager _instance = WishlistManager._internal();
  factory WishlistManager() => _instance;
  WishlistManager._internal();

  final List<SareeItem> _items = [];
  final ValueNotifier<int> wishlistCount = ValueNotifier<int>(0);

  List<SareeItem> get items => List.unmodifiable(_items);

  void toggleWishlist(SareeItem saree) {
    final index = _items.indexWhere((item) => item.name == saree.name);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.add(saree);
    }
    wishlistCount.value = _items.length;
  }

  bool isFavorite(SareeItem saree) {
    return _items.any((item) => item.name == saree.name);
  }
}

final wishlistManager = WishlistManager();
