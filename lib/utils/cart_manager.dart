import 'package:flutter/material.dart';
import '../models/sareeitem_model.dart';

class CartItem {
  final SareeItem saree;
  final String size;
  final String colorName;
  int quantity;

  CartItem({
    required this.saree,
    required this.size,
    required this.colorName,
    this.quantity = 1,
  });
}

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final ValueNotifier<List<CartItem>> _items = ValueNotifier<List<CartItem>>([]);
  ValueNotifier<List<CartItem>> get itemsListenable => _items;
  List<CartItem> get items => _items.value;

  void addItem(SareeItem saree, String size, String colorName, int quantity) {
    final existingIndex = _items.value.indexWhere(
      (item) => item.saree.name == saree.name && item.size == size && item.colorName == colorName
    );

    if (existingIndex != -1) {
      final newList = List<CartItem>.from(_items.value);
      newList[existingIndex].quantity += quantity;
      _items.value = newList;
    } else {
      _items.value = [
        ..._items.value,
        CartItem(saree: saree, size: size, colorName: colorName, quantity: quantity),
      ];
    }
  }

  void removeItem(int index) {
    final newList = List<CartItem>.from(_items.value);
    newList.removeAt(index);
    _items.value = newList;
  }

  void updateQuantity(int index, int delta) {
    final newList = List<CartItem>.from(_items.value);
    newList[index].quantity += delta;
    if (newList[index].quantity < 1) newList[index].quantity = 1;
    _items.value = newList;
  }

  int get itemCount => _items.value.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.value.fold(0, (sum, item) => sum + (item.saree.price * item.quantity));
}

final cartManager = CartManager();
