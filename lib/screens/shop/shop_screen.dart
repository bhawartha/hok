import 'package:flutter/material.dart';
import '../../models/sareeitem_model.dart';
import '../../utils/constants/colors.dart';
import '../product/product_screen.dart';
import '../product/product_card.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _selectedCategory = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  final List<String> _categories = [
    'All', 'Nauvari', 'Banarasi', 'Paithani', 'Kanjivaram', 'Chanderi',
  ];

  final List<SareeItem> _sarees = const [
    SareeItem(
      name: 'Marathi Lavani Fancy Saree',
      image: 'assets/images/Lavani.png',
      rating: 4.5,
      reviewCount: 42,
      price: 1200,
      originalPrice: 1500,
      cardColor: Color(0xFFF5EEEE),
      sareeColor: Colors.teal,
      badge: '20% OFF',
      badgeIsSale: true,
      category: 'Nauvari',
    ),
    SareeItem(
      name: 'SHYAM Premium Saree',
      image: 'assets/images/shyam.png',
      rating: 4.0,
      reviewCount: 18,
      price: 1000,
      originalPrice: 1500,
      cardColor: Color(0xFFF0F4F8),
      sareeColor: Colors.indigo,
      category: 'Nauvari',
    ),
    SareeItem(
      name: 'Kanchipuram Pattu Saree',
      image: 'assets/images/Kanchipuram.png',
      rating: 4.5,
      reviewCount: 67,
      price: 2000,
      originalPrice: 3500,
      cardColor: Color(0xFFF5F5E8),
      sareeColor: Colors.deepPurple,
      badge: 'NEW',
      badgeIsSale: false,
      category: 'Kanjivaram',
    ),
    SareeItem(
      name: 'Banarasi Silk Saree',
      image: 'assets/images/banarasi.png',
      rating: 4.0,
      reviewCount: 29,
      price: 1500,
      originalPrice: 3500,
      cardColor: Color(0xFFEEF5EE),
      sareeColor: Color(0xFF8B1A2A),
      category: 'Banarasi',
    ),
    SareeItem(
      name: 'Paithani Silk Saree',
      image: 'assets/images/paithani.png',
      rating: 4.8,
      reviewCount: 53,
      price: 3500,
      originalPrice: 5000,
      cardColor: Color(0xFFF3EEF5),
      sareeColor: Color(0xFF6B1A6B),
      badge: 'NEW',
      badgeIsSale: false,
      category: 'Paithani',
    ),
    SareeItem(
      name: 'Chanderi Cotton Saree',
      image: 'assets/images/chanderi.png',
      rating: 4.2,
      reviewCount: 31,
      price: 1800,
      originalPrice: 2500,
      cardColor: Color(0xFFF0EEF5),
      sareeColor: Color(0xFF1B3A6B),
      badge: '28% OFF',
      badgeIsSale: true,
      category: 'Chanderi',
    ),
  ];

  List<SareeItem> get _filteredSarees {
    return _sarees.where((saree) {
      final matchesSearch = saree.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 0 || saree.category == _categories[_selectedCategory];
      return matchesSearch && matchesCategory;
    }).toList();
  }

  late final List<bool> _favs;

  @override
  void initState() {
    super.initState();
    _favs = List.generate(_sarees.length, (i) => i == 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        title: Text(
          'Shop Collections',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  _buildSearchBar(),
                  const SizedBox(height: 10),
                  _buildCategoryChips(),
                  const SizedBox(height: 16),
                  _buildResultsHeader(),
                  const SizedBox(height: 6),
                  _buildProductGrid(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(Icons.search, color: Colors.grey.shade400, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val),
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Search sarees, categories...',
                  hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13.5),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(6),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.tune, color: Theme.of(context).colorScheme.primary, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final selected = _selectedCategory == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? Theme.of(context).colorScheme.primary : Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? Theme.of(context).colorScheme.primary : Colors.grey.withOpacity(0.2),
                  width: 1.2,
                ),
                boxShadow: selected
                    ? [BoxShadow(color: Theme.of(context).colorScheme.primary.withOpacity(0.2), blurRadius: 6, offset: const Offset(0, 2))]
                    : [],
              ),
              child: Text(
                _categories[i],
                style: TextStyle(
                  color: selected ? Theme.of(context).colorScheme.onPrimary : Colors.grey.shade600,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultsHeader() {
    final filtered = _filteredSarees;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('${filtered.length} sarees found', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                Text('Sort', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 13, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Icon(Icons.sort, color: Theme.of(context).colorScheme.primary, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final filtered = _filteredSarees;
    
    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.search_off, size: 48, color: Colors.grey.shade400),
              const SizedBox(height: 12),
              Text('No sarees found', style: TextStyle(color: Colors.grey.shade500, fontSize: 14)),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 14,
          childAspectRatio: 0.72,
        ),
        itemCount: filtered.length,
        itemBuilder: (_, i) => ProductCard(
          saree: filtered[i],
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProductDetailScreen(saree: filtered[i])),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

