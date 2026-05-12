import 'package:flutter/material.dart';
import 'package:hok/screens/login/login_screen.dart';
import 'package:hok/services/auth_service.dart';

import '../../models/sareeitem_model.dart';
import '../../utils/constants/colors.dart';
import '../../utils/wishlist_manager.dart';
import '../../utils/cart_manager.dart';
import '../shop/shop_screen.dart';
import '../Cart/cart_screen.dart';
import '../checkout/select_address_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final SareeItem saree;
  const ProductDetailScreen({super.key, required this.saree});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final AuthService _authService = AuthService();
  int _selectedColor = 0;
  int _selectedSize = 1;
  int _quantity = 1;

  final List<Color> _colors = const [
    Color(0xFFD64E8A),
    Color(0xFFB8860B),
    Color(0xFF1B3A6B),
    Color(0xFF1A6B3A),
    Color(0xFF6B1A1A),
  ];

  final List<String> _colorNames = const [
    'Rose Pink',
    'Golden',
    'Navy Blue',
    'Forest Green',
    'Maroon',
  ];

  final List<String> _sizes = ['5.5m', '6m', '6.5m', '7m'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_buildImageSection(), _buildDetailsSection()],
              ),
            ),
          ),
          _buildAddToCartBar(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: Theme.of(context).appBarTheme.backgroundColor,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 20,
        right: 20,
        bottom: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back, color: Theme.of(context).iconTheme.color, size: 26),
          ),
          Row(
            children: [
              Icon(Icons.share_outlined, color: Theme.of(context).iconTheme.color, size: 22),
              const SizedBox(width: 14),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
                child: Stack(
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: Theme.of(context).iconTheme.color,
                      size: 24,
                    ),
                    ValueListenableBuilder<List<CartItem>>(
                      valueListenable: cartManager.itemsListenable,
                      builder: (context, items, _) {
                        if (items.isEmpty) return const SizedBox.shrink();
                        return Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: const BoxDecoration(
                              color: kGold,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${cartManager.itemCount}',
                                style: TextStyle(
                                  color: Theme.of(context).appBarTheme.backgroundColor,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    return Container(
      width: double.infinity,
      color: widget.saree.cardColor,
      child: Stack(
        children: [
          SizedBox(
            height: 300,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Image.asset(
                  widget.saree.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          if (widget.saree.badge != null)
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: widget.saree.badgeIsSale ? kPink : const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  widget.saree.badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
          Positioned(
            top: 10,
            right: 14,
            child: ValueListenableBuilder<int>(
              valueListenable: wishlistManager.wishlistCount,
              builder: (context, _, __) {
                final isFav = wishlistManager.isFavorite(widget.saree);
                return GestureDetector(
                  onTap: () {
                    wishlistManager.toggleWishlist(widget.saree);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(isFav ? 'Removed from Wishlist' : 'Added to Wishlist'),
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Theme.of(context).colorScheme.primary,
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red.shade400 : Colors.grey.shade500,
                      size: 20,
                    ),
                  ),
                );
              }
            ),
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                (i) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == 0 ? 22 : 7,
                  height: 4,
                  decoration: BoxDecoration(
                    color: i == 0 ? kGold : Colors.grey.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsSection() {
    final saving = widget.saree.originalPrice - widget.saree.price;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildTag('Kanjivaram Silk', filled: true),
              const SizedBox(width: 8),
              _buildTag('Limited Stock', filled: false),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.saree.name,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '₹${_fmt(widget.saree.price)}',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '₹${_fmt(widget.saree.originalPrice)}',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 15,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: Colors.grey.shade500,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'Save ₹${_fmt(saving)}',
                  style: TextStyle(
                    color: Colors.green.shade700,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ...List.generate(
                5,
                (i) => Icon(
                  Icons.star_rounded,
                  color: i < widget.saree.rating.floor() ? const Color(0xFFFFB800) : Colors.grey.shade300,
                  size: 18,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${widget.saree.rating} (${widget.saree.reviewCount} reviews)',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.grey.withOpacity(0.1), thickness: 1, height: 1),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'SELECT COLOUR',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                _colorNames[_selectedColor],
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(_colors.length, (i) {
              final sel = _selectedColor == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedColor = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 10),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _colors[i],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: sel ? Theme.of(context).colorScheme.primary : Colors.transparent,
                      width: 2.5,
                    ),
                    boxShadow: sel
                        ? [
                            BoxShadow(
                              color: _colors[i].withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ]
                        : [],
                  ),
                  child: sel ? const Icon(Icons.check, color: Colors.white, size: 14) : null,
                ),
              );
            }),
          ),
          const SizedBox(height: 18),
          Text(
            'SELECT SIZE',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(_sizes.length, (i) {
              final sel = _selectedSize == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedSize = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: sel ? Theme.of(context).colorScheme.primary : Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: sel ? Theme.of(context).colorScheme.primary : Colors.grey.withOpacity(0.3),
                      width: 1.2,
                    ),
                    boxShadow: sel
                        ? [
                            BoxShadow(
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.25),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: Text(
                    _sizes[i],
                    style: TextStyle(
                      color: sel ? Theme.of(context).colorScheme.onPrimary : Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 18),
          Text(
            'QUANTITY',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _qtyButton(Icons.remove, () {
                if (_quantity > 1) setState(() => _quantity--);
              }),
              Container(
                width: 48,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.symmetric(
                    horizontal: BorderSide(color: Colors.grey.withOpacity(0.3)),
                  ),
                ),
                child: Text(
                  '$_quantity',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              _qtyButton(Icons.add, () => setState(() => _quantity++)),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.grey.withOpacity(0.1), thickness: 1, height: 1),
          const SizedBox(height: 16),
          Text(
            'DESCRIPTION',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Exquisite handcrafted saree woven with pure silk and real zari. '
            'Features traditional temple border and rich pallu with intricate '
            'floral motifs. Perfect for weddings and festive occasions.',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 13.5,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _infoBadge(
                  Icons.local_shipping_outlined,
                  'Free Shipping',
                  'Orders over ₹2,000',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoBadge(
                  Icons.refresh_rounded,
                  '30-Day Return',
                  'Hassle Free',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildAddToCartBar() {
    return Container(
      color: Theme.of(context).cardColor,
      padding: EdgeInsets.only(
        top: 12,
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      child: Row(
        children: [
          ValueListenableBuilder<int>(
            valueListenable: wishlistManager.wishlistCount,
            builder: (context, _, __) {
              final isFav = wishlistManager.isFavorite(widget.saree);
              return GestureDetector(
                onTap: () {
                  wishlistManager.toggleWishlist(widget.saree);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isFav ? 'Removed from Wishlist' : 'Added to Wishlist'),
                      duration: const Duration(seconds: 1),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                  );
                },
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red.shade400 : Colors.grey.shade500,
                    size: 22,
                  ),
                ),
              );
            }
          ),
          const SizedBox(width: 10),
          Expanded(
              child: GestureDetector(
                onTap: () {
                  if (_authService.currentUser == null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                    return;
                  }
                  cartManager.addItem(
                    widget.saree,
                    _sizes[_selectedSize],
                    _colorNames[_selectedColor],
                    _quantity,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${widget.saree.name} added to cart!'),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      action: SnackBarAction(
                        label: 'VIEW CART',
                        textColor: Colors.white,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const CartScreen()),
                          );
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Add to Cart',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (_authService.currentUser == null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SelectAddressScreen()),
                );
              },
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: kGold,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    'Buy Now',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String label, {required bool filled}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? kPink : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: filled ? const Color(0xFFD4A0B0) : Colors.grey.withOpacity(0.4),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: filled ? Theme.of(context).colorScheme.primary : Colors.grey.shade600,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 18, color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }

  Widget _infoBadge(IconData icon, String title, String sub) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: kGold, size: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  sub,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(int n) => n.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (m) => '${m[1]},',
      );
}
