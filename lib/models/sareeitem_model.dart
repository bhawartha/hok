import 'dart:ui';

class SareeItem {
  final String name;
  final String image;
  final double rating;
  final int reviewCount;
  final int price;
  final int originalPrice;
  final Color cardColor;
  final Color sareeColor;
  final String? badge;
  final bool badgeIsSale;
  final String? category; // Added for filtering

  const SareeItem({
    required this.name,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.price,
    required this.originalPrice,
    required this.cardColor,
    required this.sareeColor,
    this.badge,
    this.badgeIsSale = false,
    this.category,
  });
}
