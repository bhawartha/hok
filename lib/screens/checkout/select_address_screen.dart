import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';
import '../../models/address_model.dart';
import 'widgets/checkout_widgets.dart';
import 'select_payment_screen.dart';
import '../../models/order_model.dart';
import '../../models/sareeitem_model.dart';

class SelectAddressScreen extends StatefulWidget {
  const SelectAddressScreen({super.key});

  @override
  State<SelectAddressScreen> createState() => _SelectAddressScreenState();
}

class _SelectAddressScreenState extends State<SelectAddressScreen> {
  final List<AddressModel> _addresses = [
    const AddressModel(
      name: 'Pranali Deshmukh',
      fullAddress: 'Flat 4B, Shivaji Nagar, Pune, Maharashtra — 411005',
      phone: '+91 98765 43210',
      label: 'Home',
      isDefault: true,
    ),
    const AddressModel(
      name: 'Pranali Deshmukh',
      fullAddress: '3rd Floor, Tech Park, Hinjewadi, Pune — 411057',
      phone: '+91 98765 43210',
      label: 'Office',
      isDefault: false,
    ),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        title: Text(
          'Buy Now',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Theme.of(context).colorScheme.onPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const CheckoutStepper(currentStep: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR ITEM',
                    style: TextStyle(
                      color: kGold,
                      fontSize: 12,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const OrderItemCard(
                    item: SareeItem(
                      name: 'Kanchipuram Pattu Saree',
                      image: 'assets/images/Kanchipuram.png',
                      rating: 4.5,
                      reviewCount: 120,
                      price: 2000,
                      originalPrice: 2500,
                      cardColor: Colors.white,
                      sareeColor: Colors.teal,
                    ),
                    showChange: true,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'DELIVER TO',
                    style: TextStyle(
                      color: kGold,
                      fontSize: 12,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(_addresses.length, (index) {
                    return AddressCard(
                      address: _addresses[index],
                      isSelected: _selectedIndex == index,
                      onTap: () => setState(() => _selectedIndex = index),
                    );
                  }),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context).cardColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add, color: Theme.of(context).colorScheme.primary, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Add New Address',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.local_shipping_outlined, color: Colors.orange, size: 20),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Expected Delivery: 3–5 Business Days',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            const Text(
                              'Free shipping on this order',
                              style: TextStyle(color: Colors.grey, fontSize: 11),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            final mockOrder = OrderModel(
              orderId: '#HOK-2026',
              date: '03 Dec 2025',
              status: OrderStatus.placed,
              items: [
                const SareeItem(
                  name: 'Kanchipuram Pattu Saree',
                  image: 'assets/images/Kanchipuram.png',
                  rating: 4.5,
                  reviewCount: 120,
                  price: 2000,
                  originalPrice: 2500,
                  cardColor: Colors.white,
                  sareeColor: Colors.teal,
                )
              ],
              deliveryAddress: _addresses[_selectedIndex],
              paymentMethod: 'Google Pay',
              itemTotal: 2000,
              discount: 500,
              shippingCharge: 0,
            );
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SelectPaymentScreen(order: mockOrder)),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            minimumSize: const Size(double.infinity, 54),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text(
            'CONTINUE TO PAYMENT',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
        ),
      ),
    );
  }
}
