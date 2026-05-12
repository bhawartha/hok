import 'package:flutter/material.dart';
import '../../utils/constants/colors.dart';
import '../../models/order_model.dart';
import 'widgets/checkout_widgets.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderModel order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        title: Text(
          'Order Detail',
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
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Invoice ↓',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ORDER ID', style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                    Text(
                      order.orderId,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                _statusBadge('Shipped'),
              ],
            ),
            const SizedBox(height: 24),
            const Text('ITEMS ORDERED', style: TextStyle(color: kGold, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 12),
            ...order.items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OrderItemCard(item: item),
            )),
            const SizedBox(height: 24),
            const Text('TRACK SHIPMENT', style: TextStyle(color: kGold, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 12),
            _buildTrackShipment(context),
            const SizedBox(height: 24),
            const Text('ORDER DETAILS', style: TextStyle(color: kGold, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 12),
            _buildOrderDetailsTable(context),
            const SizedBox(height: 24),
            const Text('DELIVERY ADDRESS', style: TextStyle(color: kGold, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.1)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.home_outlined, color: Colors.blueAccent, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.deliveryAddress.name,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(order.deliveryAddress.fullAddress, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.phone_outlined, size: 14, color: kGold),
                            const SizedBox(width: 4),
                            Text(
                              order.deliveryAddress.phone,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackShipment(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tracking ID', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const Text('DELHIVERY-8821090', style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 20),
          _trackStep(context, 'Order Placed', 'Payment confirmed via GPay', '03 Dec - 2:15 PM', true, true),
          _trackStep(context, 'Packed & Ready', 'Item packed at our Pune warehouse', '04 Dec - 10:30 AM', true, true),
          _trackStep(context, 'Out for Delivery', 'With Delhivery courier partner', '05 Dec - 9:00 AM', true, false),
          _trackStep(context, 'Delivered', 'Expected by Wed, 11 Dec 2025', '', false, false, isLast: true),
        ],
      ),
    );
  }

  Widget _trackStep(BuildContext context, String title, String subtitle, String time, bool isCompleted, bool isActive, {bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: isActive ? Theme.of(context).colorScheme.primary : (isCompleted ? kGold : Colors.grey.shade300),
                shape: BoxShape.circle,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? kGold : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: isCompleted ? Theme.of(context).colorScheme.onSurface : Colors.grey,
                ),
              ),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
              if (time.isNotEmpty)
                Text(time, style: const TextStyle(color: kGold, fontSize: 11, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderDetailsTable(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          _tableRow(context, 'Order Date', '03 Dec 2025'),
          const Divider(height: 1),
          _tableRow(context, 'Payment', 'Google Pay', icon: Icons.account_balance_wallet_outlined),
          const Divider(height: 1),
          _tableRow(context, 'Item Total', '₹${order.itemTotal}'),
          const Divider(height: 1),
          _tableRow(context, 'Discount', '-₹${order.discount}', textColor: Colors.green),
          const Divider(height: 1),
          _tableRow(context, 'Shipping', 'FREE', textColor: Colors.green),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Paid', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(
                  '₹${order.totalPaid}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: kGold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableRow(BuildContext context, String label, String value, {Color? textColor, IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
          Row(
            children: [
              if (icon != null) ...[Icon(icon, size: 14, color: Colors.blueAccent), const SizedBox(width: 4)],
              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: textColor ?? Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: Colors.blue.shade700, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}
