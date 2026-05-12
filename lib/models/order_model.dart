import 'address_model.dart';
import 'sareeitem_model.dart';

enum OrderStatus {
  placed,
  packed,
  shipped,
  delivered,
}

class OrderModel {
  final String orderId;
  final String date;
  final OrderStatus status;
  final List<SareeItem> items;
  final AddressModel deliveryAddress;
  final String paymentMethod;
  final double itemTotal;
  final double discount;
  final double shippingCharge;
  final String? trackingId;

  const OrderModel({
    required this.orderId,
    required this.date,
    required this.status,
    required this.items,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.itemTotal,
    required this.discount,
    required this.shippingCharge,
    this.trackingId,
  });

  double get totalPaid => itemTotal - discount + shippingCharge;
}
