import 'package:cloud_firestore/cloud_firestore.dart';

class AdminOrderItem {
  final String name;
  final int price;
  final int quantity;
  const AdminOrderItem(
      {required this.name, required this.price, required this.quantity});
}

class AdminOrderModel {
  final String id;
  final List<AdminOrderItem> items;
  final int subtotal;
  final int deliveryCharges;
  final int total;
  final String address;
  final String instructions;
  final String paymentMethod;
  final String status; // placed, preparing, delivered, cancelled
  final DateTime createdAt;
  final int expectedMins;

  const AdminOrderModel({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.deliveryCharges,
    required this.total,
    required this.address,
    required this.instructions,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
    required this.expectedMins,
  });

  factory AdminOrderModel.fromMap(Map<String, dynamic> m) {
    final raw = (m['items'] as List?) ?? [];
    return AdminOrderModel(
      id: m['orderId'] ?? '',
      items: raw
          .map((e) => AdminOrderItem(
                name: e['name'] ?? '',
                price: (e['price'] as num?)?.toInt() ?? 0,
                quantity: (e['quantity'] as num?)?.toInt() ?? 1,
              ))
          .toList(),
      subtotal: (m['subtotal'] as num?)?.toInt() ?? 0,
      deliveryCharges: (m['deliveryCharges'] as num?)?.toInt() ?? 0,
      total: (m['total'] as num?)?.toInt() ?? 0,
      address: m['address'] ?? '',
      instructions: m['instructions'] ?? '',
      paymentMethod: m['paymentMethod'] ?? '',
      status: m['status'] ?? 'placed',
      createdAt: (m['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      expectedMins: (m['expectedMins'] as num?)?.toInt() ?? 20,
    );
  }

  int get itemCount => items.fold(0, (sum, e) => sum + e.quantity);

  bool get isNew => status == 'placed';
  bool get isPreparing => status == 'preparing';
  bool get isDelivered => status == 'delivered';
  bool get isCancelled => status == 'cancelled';

  String get statusLabel {
    switch (status) {
      case 'preparing':
        return 'Preparing';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return 'New';
    }
  }

  String get dateText {
    String t(int n) => n.toString().padLeft(2, '0');
    return '${t(createdAt.day)}-${t(createdAt.month)}-${createdAt.year}';
  }

  String get timeText {
    final h = createdAt.hour % 12 == 0 ? 12 : createdAt.hour % 12;
    final m = createdAt.minute.toString().padLeft(2, '0');
    return '$h:$m ${createdAt.hour >= 12 ? 'PM' : 'AM'}';
  }
}