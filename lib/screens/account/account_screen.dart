import 'package:flutter/material.dart';
import 'package:hok/screens/account/payment/payment_method.dart';
import 'package:hok/screens/account/profile/profileedit.dart';
import 'package:hok/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../utils/constants/colors.dart';
import '../helpandsupport/help_and_support.dart';
import '../login/login_screen.dart';
import '../register/register_screen.dart';
import '../orders/orders_screen.dart';
import 'address/address_screen.dart';

// ─── Color Palette (same as HomeScreen) ──────────────────────────────────────

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final AuthService _authService = AuthService();
  int _currentNav = 4; // Account tab selected

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        final user = snapshot.data;

        if (user == null) {
          return _buildGuestView();
        }

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProfileHeader(),
                      _buildStatsRow(),
                      const SizedBox(height: 10),
                      _buildSectionLabel('ACCOUNT SETTINGS'),
                      const SizedBox(height: 8),
                      _buildMenuCard([
                        _MenuItem(
                          icon: Icons.person_outline,
                          iconBg: const Color(0xFFE8EAF6),
                          iconColor: const Color(0xFF3F51B5),
                          label: 'Edit Profile',
                        ),
                        _MenuItem(
                          icon: Icons.location_on_outlined,
                          iconBg: const Color(0xFFFCE4EC),
                          iconColor: const Color(0xFFE91E63),
                          label: 'Manage Addresses',
                        ),
                        _MenuItem(
                          icon: Icons.credit_card_outlined,
                          iconBg: const Color(0xFFE3F2FD),
                          iconColor: const Color(0xFF1565C0),
                          label: 'Payment Methods',
                          isLast: true,
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _buildSectionLabel('SUPPORT'),
                      const SizedBox(height: 8),
                      _buildMenuCard([
                        _MenuItem(
                          icon: Icons.receipt_long_outlined,
                          iconBg: const Color(0xFFE8F5E9),
                          iconColor: const Color(0xFF2E7D32),
                          label: 'My Orders',
                        ),
                        _MenuItem(
                          icon: Icons.notifications_none_outlined,
                          iconBg: const Color(0xFFFFF8E1),
                          iconColor: const Color(0xFFF9A825),
                          label: 'Notifications',
                        ),
                        _MenuItem(
                          icon: Icons.chat_bubble_outline,
                          iconBg: const Color(0xFFF3E5F5),
                          iconColor: const Color(0xFF7B1FA2),
                          label: 'Help & Support',
                          isLast: true,
                        ),
                      ]),
                      const SizedBox(height: 28),
                      // Logout button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GestureDetector(
                          onTap: () async {
                            final navigator = Navigator.of(context);
                            await _authService.signOut();
                            if (mounted) {
                              navigator.pushAndRemoveUntil(
                                MaterialPageRoute(builder: (context) => const LoginScreen()),
                                (route) => false,
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.logout_rounded, color: Theme.of(context).colorScheme.primary, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Log Out',
                                  style: TextStyle(
                                    color: Theme.of(context).colorScheme.primary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGuestView() {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_outline,
                  size: 50,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Welcome to Gharana',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'PlayfairDisplay',
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Log in to track orders, save favorites, and manage your profile.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  ).then((_) => setState(() {}));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Log In', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                  ).then((_) => setState(() {}));
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  side: BorderSide(color: Theme.of(context).colorScheme.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  'Create Account',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Profile Header ─────────────────────────────────────────────────────────
  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.primary,
      padding: const EdgeInsets.only(top: 28, bottom: 32),
      child: Column(
        children: [
          const SizedBox(height: 50),
          // Avatar circle
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: kGold,
              shape: BoxShape.circle,
              border: Border.all(color: kGold, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: kGold.withOpacity(0.4),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Center(
              child: Text(
                (_authService.currentUser?.displayName != null && _authService.currentUser!.displayName!.isNotEmpty)
                    ? _authService.currentUser!.displayName![0].toUpperCase()
                    : (_authService.currentUser?.email != null && _authService.currentUser!.email!.isNotEmpty)
                        ? _authService.currentUser!.email![0].toUpperCase()
                        : 'G',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            _authService.currentUser?.displayName ?? 'Gharana User',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _authService.currentUser?.email ?? 'user@gmail.com',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.65),
                  fontSize: 12,
                ),
              ),
              Text(
                '  ·  ',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 12,
                ),
              ),
              Text(
                '+91 98765 43210',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.65),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Stats Row ──────────────────────────────────────────────────────────────
  Widget _buildStatsRow() {
    final stats = [
      {'value': '4', 'label': 'Orders'},
      {'value': '3', 'label': 'Wishlist'},
      {'value': '2', 'label': 'Reviews'},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      transform: Matrix4.translationValues(0, -20, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: List.generate(stats.length, (i) {
          final isLast = i == stats.length - 1;
          return Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                border: Border(
                  right: isLast
                      ? BorderSide.none
                      : BorderSide(color: Colors.grey.shade200, width: 1),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    stats[i]['value']!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    stats[i]['label']!,
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── Section Label ──────────────────────────────────────────────────────────
  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        label,
        style: const TextStyle(
          color: kGold,
          fontSize: 10.5,
          letterSpacing: 2.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ── Menu Card ──────────────────────────────────────────────────────────────
  Widget _buildMenuCard(List<_MenuItem> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          final item = items[i];
          return GestureDetector(
            onTap: () {
              // Navigate based on the EXACT label defined in the items list above
              if (item.label == 'Edit Profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EditProfileScreen(),
                  ),
                );
              } else if (item.label == 'Manage Addresses') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddressesScreen(),
                  ),
                );
              } else if (item.label == 'Payment Methods') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PaymentMethodsScreen(),
                  ),
                );
              } else if (item.label == 'My Orders') {
                // Fixed: Matched the capitalization of 'My Orders'
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OrdersScreen()),
                );
              } else if (item.label == 'Notifications') {
                // TODO: Replace with your actual NotificationsScreen once created
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Notifications Screen not yet built'),
                  ),
                );
              } else if (item.label == 'Help & Support') {
                // Fixed: Added correct routing for Help & Support
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HelpAndSupportScreen(),
                  ),
                );
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: item.isLast
                    ? null
                    : Border(
                        bottom: BorderSide(
                          color: Colors.grey.shade100,
                          width: 1,
                        ),
                      ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: item.iconBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(item.icon, color: item.iconColor, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      item.label,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey.shade400,
                    size: 20,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── Bottom Navigation (same as HomeScreen) ─────────────────────────────────
}

// ── MenuItem model ─────────────────────────────────────────────────────────────
class _MenuItem {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final bool isLast;

  _MenuItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    this.isLast = false,
  });
}
