import 'package:flutter/material.dart';
import 'package:hok/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../login/login_screen.dart';
import '../register/register_screen.dart';

import '../../utils/constants/colors.dart';
import '../../models/order_model.dart';
import '../../models/address_model.dart';
import '../../models/sareeitem_model.dart';
import '../checkout/order_detail_screen.dart';
import '../product/product_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final AuthService _authService = AuthService();
  final List<Map<String, dynamic>> _orders = [
    {
      'orderId': 'Order #1245',
      'date': '03 Dec 2025',
      'status': 'Delivered',
      'statusColor': const Color(0xFF2E7D32),
      'statusBg': const Color(0xFFE8F5E9),
      'name': 'Kanjivaram Silk Saree',
      'image': 'assets/images/Kanchipuram.png',
      'items': '1 item · Pink · 6m',
      'price': '₹9,999',
      'sareeColor': const Color(0xFFD64E8A),
      'action': 'View Details',
      'actionOutlined': true,
    },
    {
      'orderId': 'Order #1190',
      'date': '28 Nov 2025',
      'status': 'Shipped',
      'statusColor': const Color(0xFF1565C0),
      'statusBg': const Color(0xFFE3F2FD),
      'name': 'Banarasi Saree',
      'image': 'assets/images/banarasi.png',
      'items': '1 item · Gold · 6m',
      'price': '₹6,499',
      'sareeColor': const Color(0xFFB8860B),
      'action': 'Track Order',
      'actionOutlined': true,
    },
    {
      'orderId': 'Order #1088',
      'date': '20 Nov 2025',
      'status': 'Processing',
      'statusColor': const Color(0xFFE65100),
      'statusBg': const Color(0xFFFFF3E0),
      'name': 'Paithani Saree',
      'image': 'assets/images/paithani.png',
      'items': '1 item · Green · 6.5m',
      'price': '₹12,500',
      'sareeColor': const Color(0xFF1A6B3A),
      'action': 'View Details',
      'actionOutlined': true,
    },
    {
      'orderId': 'Order #0987',
      'date': '10 Nov 2025',
      'status': 'Delivered',
      'statusColor': const Color(0xFF2E7D32),
      'statusBg': const Color(0xFFE8F5E9),
      'name': 'Chanderi Silk Saree',
      'image': 'assets/images/chanderi.png',
      'items': '1 item · Blue · 6m',
      'price': '₹7,299',
      'sareeColor': const Color(0xFF1B3A6B),
      'action': 'View Details',
      'actionOutlined': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return _buildGuestView();
        }

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.primary,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'My Orders',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
                fontFamily: 'PlayfairDisplay',
              ),
            ),
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _orders.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _buildOrderCard(_orders[i]),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGuestView() {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        title: const Text('My Orders', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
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
                  Icons.receipt_long_outlined,
                  size: 50,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Track Your Orders',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay'),
              ),
              const SizedBox(height: 12),
              Text(
                'Log in to see your past orders, track current shipments, and manage returns.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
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
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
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

  Widget _buildOrderCard(Map<String, dynamic> order) {
    return Container(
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
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order['orderId'],
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      order['date'],
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: order['statusBg'] as Color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order['status'],
                    style: TextStyle(
                      color: order['statusColor'] as Color,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Divider(color: Colors.grey.shade100, thickness: 1, height: 1),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(
                      saree: SareeItem(
                        name: order['name'],
                        image: order['image'],
                        rating: 4.5,
                        reviewCount: 100,
                        price: int.parse(order['price'].replaceAll('₹', '').replaceAll(',', '')),
                        originalPrice: 12000,
                        cardColor: Colors.white,
                        sareeColor: order['sareeColor'],
                        category: 'Saree',
                      ),
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 62,
                    decoration: BoxDecoration(
                      color: kCream,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Image.asset(
                          order['image'] as String,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order['name'],
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          order['items'],
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Divider(color: Colors.grey.shade100, thickness: 1, height: 1),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order['price'],
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    const mockAddress = AddressModel(
                      name: 'Pranali Deshmukh',
                      fullAddress: 'Flat 4B, Shivaji Nagar, Pune, Maharashtra — 411005',
                      phone: '+91 98765 43210',
                      label: 'Home',
                      isDefault: true,
                    );

                    final mockOrder = OrderModel(
                      orderId: order['orderId'],
                      date: order['date'],
                      status: order['status'] == 'Delivered' ? OrderStatus.delivered : OrderStatus.shipped,
                      items: [
                        SareeItem(
                          name: order['name'],
                          image: order['image'],
                          rating: 4.5,
                          reviewCount: 100,
                          price: int.parse(order['price'].replaceAll('₹', '').replaceAll(',', '')),
                          originalPrice: 12000,
                          cardColor: Colors.white,
                          sareeColor: order['sareeColor'],
                        )
                      ],
                      deliveryAddress: mockAddress,
                      paymentMethod: 'Google Pay',
                      itemTotal: double.parse(order['price'].replaceAll('₹', '').replaceAll(',', '')),
                      discount: 500,
                      shippingCharge: 0,
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OrderDetailScreen(order: mockOrder)),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Theme.of(context).colorScheme.primary, width: 1.5),
                    ),
                    child: Text(
                      order['action'],
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
