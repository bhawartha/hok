import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';
import '../../models/order_model.dart';
import 'widgets/checkout_widgets.dart';
import 'review_order_screen.dart';

class SelectPaymentScreen extends StatefulWidget {
  final OrderModel order;
  const SelectPaymentScreen({super.key, required this.order});

  @override
  State<SelectPaymentScreen> createState() => _SelectPaymentScreenState();
}

class _SelectPaymentScreenState extends State<SelectPaymentScreen> {
  String _selectedMethod = 'Google Pay';

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'title': 'UPI',
      'methods': [
        {'name': 'Google Pay', 'icon': Icons.account_balance_wallet_outlined, 'subtitle': 'pranali@okaxis'},
        {'name': 'PhonePe', 'icon': Icons.account_balance_wallet_outlined, 'subtitle': '9876543210@ybl'},
      ]
    },
    {
      'title': 'CARDS',
      'methods': [
        {'name': 'Credit / Debit Card', 'icon': Icons.credit_card_outlined, 'subtitle': 'Visa, Mastercard, RuPay'},
      ]
    },
    {
      'title': 'OTHERS',
      'methods': [
        {'name': 'Net Banking', 'icon': Icons.account_balance_outlined, 'subtitle': 'All major banks available'},
        {'name': 'Cash on Delivery', 'icon': Icons.money_outlined, 'subtitle': 'Pay at your doorstep'},
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        title: Text(
          'Select Payment',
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
          const CheckoutStepper(currentStep: 2),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ..._paymentMethods.map((section) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          section['title'],
                          style: const TextStyle(
                            color: kGold,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      ...section['methods'].map<Widget>((method) => _buildPaymentCard(method)).toList(),
                    ],
                  )),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Amount',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  '₹${widget.order.totalPaid}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final updatedOrder = OrderModel(
                  orderId: widget.order.orderId,
                  date: widget.order.date,
                  status: widget.order.status,
                  items: widget.order.items,
                  deliveryAddress: widget.order.deliveryAddress,
                  paymentMethod: _selectedMethod,
                  itemTotal: widget.order.itemTotal,
                  discount: widget.order.discount,
                  shippingCharge: widget.order.shippingCharge,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ReviewOrderScreen(order: updatedOrder)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                minimumSize: const Size(double.infinity, 54),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('CONTINUE TO REVIEW', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentCard(Map<String, dynamic> method) {
    bool isSelected = _selectedMethod == method['name'];
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = method['name']),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.primary.withOpacity(0.1),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(method['icon'] as IconData, color: kGold, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method['name'] as String,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    method['subtitle'] as String,
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: method['name'] as String,
              groupValue: _selectedMethod,
              onChanged: (val) => setState(() => _selectedMethod = val!),
              activeColor: kGold,
            ),
          ],
        ),
      ),
    );
  }
}
