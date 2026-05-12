import 'dart:async';
import 'package:flutter/material.dart';
import '../../bottom_bar.dart';
import '../../main.dart';
import '../../models/sareeitem_model.dart';
import '../../utils/constants/colors.dart';
import '../Cart/cart_screen.dart';
import '../product/product_screen.dart';
import '../product/product_card.dart';
import '../account/account_screen.dart';
import '../shop/shop_screen.dart';
import '../login/login_screen.dart';
import '../../services/auth_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();
  int _selectedCategoryIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // Banner State
  final PageController _bannerController = PageController();
  int _currentBannerIndex = 0;
  Timer? _bannerTimer;

  final List<String> _categories = [
    'All',
    'Nauvari',
    'Banarasi',
    'Paithani',
    'Kanjivaram',
    'Chanderi',
  ];

  final List<Map<String, String>> _banners = [
    {
      'title': 'NEW COLLECTION 2026',
      'subtitle': 'Elegance That Defines You.',
      'description': 'Handcrafted sarees for every occasion — weddings, festivals & beyond.',
    },
    {
      'title': 'EXCLUSIVE OFFERS',
      'subtitle': 'Timeless Beauty, Modern Grace.',
      'description': 'Discover our luxury collection with exclusive seasonal discounts.',
    },
    {
      'title': 'HERITAGE SERIES',
      'subtitle': 'The Art of Silk Weaving.',
      'description': 'Direct from artisans to your doorstep. Experience authentic craftsmanship.',
    },
  ];

  final List<SareeItem> _allSarees = [
    const SareeItem(
      name: 'Marathi Lavani Fancy Saree',
      image: 'assets/images/Lavani.png',
      price: 2499,
      originalPrice: 2999,
      rating: 4.5,
      reviewCount: 120,
      cardColor: Color(0xFFF5EEEE),
      sareeColor: Colors.teal,
      badge: 'SALE',
      category: 'Nauvari',
    ),
    const SareeItem(
      name: 'SHYAM Premium Saree',
      image: 'assets/images/shyam.png',
      price: 3199,
      originalPrice: 3999,
      rating: 4.7,
      reviewCount: 80,
      cardColor: Color(0xFFF0F4F8),
      sareeColor: Colors.indigo,
      category: 'Banarasi',
    ),
    const SareeItem(
      name: 'Banarasi Silk Classic',
      image: 'assets/images/banarasi.png',
      price: 4500,
      originalPrice: 5500,
      rating: 4.8,
      reviewCount: 45,
      cardColor: Color(0xFFE8F5E9),
      sareeColor: Color(0xFF8B1A2A),
      category: 'Banarasi',
    ),
    const SareeItem(
      name: 'Paithani Heritage Gold',
      image: 'assets/images/paithani.png',
      price: 3800,
      originalPrice: 4200,
      rating: 4.6,
      reviewCount: 62,
      cardColor: Color(0xFFF3E5F5),
      sareeColor: Color(0xFF6B1A6B),
      badge: 'NEW',
      category: 'Paithani',
    ),
    const SareeItem(
      name: 'Kanchipuram Pattu Saree',
      image: 'assets/images/Kanchipuram.png',
      price: 5200,
      originalPrice: 6000,
      rating: 4.9,
      reviewCount: 30,
      cardColor: Color(0xFFFFF3E0),
      sareeColor: Colors.deepPurple,
      category: 'Kanjivaram',
    ),
    const SareeItem(
      name: 'Chanderi Cotton Blend',
      image: 'assets/images/chanderi.png',
      price: 1800,
      originalPrice: 2200,
      rating: 4.3,
      reviewCount: 55,
      cardColor: Color(0xFFE1F5FE),
      sareeColor: Color(0xFF1B3A6B),
      category: 'Chanderi',
    ),
  ];

  List<SareeItem> get _filteredSarees {
    String selectedCategory = _categories[_selectedCategoryIndex];
    return _allSarees.where((saree) {
      bool categoryMatch = selectedCategory == 'All' || saree.category == selectedCategory;
      bool searchMatch = saree.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return categoryMatch && searchMatch;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _startBannerTimer();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_bannerController.hasClients) {
        int nextPageIndex = (_currentBannerIndex + 1) % _banners.length;
        _bannerController.animateToPage(
          nextPageIndex,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroBanner(),
            const SizedBox(height: 16),
            _buildSearchBar(),
            const SizedBox(height: 14),
            _buildCategoryChips(),
            const SizedBox(height: 20),
            _buildFeaturedHeader(),
            const SizedBox(height: 12),
            _buildProductGrid(),
            const SizedBox(height: 40), // Extra space for better scrolling
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(MediaQuery.of(context).padding.top + 30),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Builder(
                  builder: (context) {
                    return IconButton(
                      icon: Icon(Icons.menu, color: Theme.of(context).colorScheme.onSurface),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    );
                  },
                ),
                Image.asset(
                  'assets/images/kaushikilogo.png',
                  width: 200,
                  height: 40,
                ),
                Row(
                  children: [
                    Stack(
                      children: [
                        IconButton(
                          icon: Icon(Icons.shopping_bag_outlined, color: Theme.of(context).colorScheme.onSurface),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const CartScreen()),
                            );
                          },
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: const BoxDecoration(
                              color: kGold,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Text(
                                '2',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          StreamBuilder(
            stream: _authService.authStateChanges,
            builder: (context, snapshot) {
              final user = snapshot.data;
              return DrawerHeader(
                decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: kGold,
                      child: Text(
                        (user?.displayName != null && user!.displayName!.isNotEmpty)
                            ? user.displayName![0].toUpperCase()
                            : (user?.email != null && user!.email!.isNotEmpty)
                                ? user.email![0].toUpperCase()
                                : 'G',
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      user?.displayName ?? "Guest User",
                      style: TextStyle(color: Theme.of(context).colorScheme.onPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      user?.email ?? "Welcome to Gharana",
                      style: TextStyle(color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.7), fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),
          _drawerItem(Icons.home_outlined, "Home", () => Navigator.pop(context)),
          _drawerItem(Icons.person_outline, "Account", () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountScreen()));
          }),
          _drawerItem(Icons.color_lens_outlined, "Toggle Theme", () {
            themeNotifier.value = themeNotifier.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
            Navigator.pop(context);
          }),
          const Divider(),
          StreamBuilder(
            stream: _authService.authStateChanges,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return _drawerItem(Icons.logout, "LogOut", () async {
                  final scaffoldMessenger = ScaffoldMessenger.of(context);
                  final navigator = Navigator.of(context);
                  await _authService.signOut();
                  if (mounted) {
                    Navigator.pop(context); // Close drawer
                    navigator.pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  }
                });
              } else {
                return _drawerItem(Icons.login, "LogIn", () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  );
                });
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.w500)),
      onTap: onTap,
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      height: 250,
      width: double.infinity,
      color: Theme.of(context).colorScheme.primary,
      child: Stack(
        children: [
          PageView.builder(
            controller: _bannerController,
            onPageChanged: (index) {
              setState(() {
                _currentBannerIndex = index;
              });
            },
            itemCount: _banners.length,
            itemBuilder: (context, index) {
              final banner = _banners[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      banner['title']!,
                      style: const TextStyle(color: kGold, fontSize: 11, letterSpacing: 2.5, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      banner['subtitle']!.split('.')[0], // Get first part
                      style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold, height: 1.1),
                    ),
                    Text(
                      banner['subtitle']!.contains('.') ? banner['subtitle']!.split('.')[1] : '', // Get second part if exists
                      style: const TextStyle(color: kGold, fontSize: 30, fontWeight: FontWeight.bold, height: 1.1, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      banner['description']!,
                      style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: Row(
              children: List.generate(
                _banners.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(right: 6),
                  width: i == _currentBannerIndex ? 24 : 8,
                  height: 4,
                  decoration: BoxDecoration(
                    color: i == _currentBannerIndex ? kGold : Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShopScreen())),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'SHOP NOW',
                  style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 2),
                ),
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
            if (_searchQuery.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.close, size: 18),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchQuery = "";
                  });
                },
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
          final selected = _selectedCategoryIndex == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategoryIndex = i),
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

  Widget _buildFeaturedHeader() {
    final filteredCount = _filteredSarees.length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('HAND-PICKED', style: TextStyle(color: kGold, fontSize: 10.5, letterSpacing: 2.5, fontWeight: FontWeight.w700)),
              Text(
                _searchQuery.isEmpty ? 'Featured Sarees' : 'Search Results ($filteredCount)',
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShopScreen())),
            child: Row(
              children: [
                Text('See All', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward, color: Theme.of(context).colorScheme.primary, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final sarees = _filteredSarees;
    
    if (sarees.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60),
          child: Column(
            children: [
              Icon(Icons.search_off_rounded, size: 64, color: Colors.grey.shade300),
              const SizedBox(height: 16),
              Text(
                'No sarees found for "$_searchQuery"',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
              ),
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
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemCount: sarees.length,
        itemBuilder: (_, i) => ProductCard(
          saree: sarees[i],
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProductDetailScreen(saree: sarees[i])),
            );
          },
        ),
      ),
    );
  }
}
