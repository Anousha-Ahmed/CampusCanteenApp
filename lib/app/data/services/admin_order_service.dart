import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/admin_order_model.dart';

class AdminOrderService {
  final _db = FirebaseFirestore.instance;

  /// Sab users ke orders, naye pehle (live)
  Stream<List<AdminOrderModel>> watchAll() {
    return _db.collection('orders').snapshots().map((snap) {
      final list =
          snap.docs.map((d) => AdminOrderModel.fromMap(d.data())).toList();
      list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return list;
    });
  }

  Future<void> updateStatus(String orderId, String status) {
    return _db.collection('orders').doc(orderId).update({'status': status});
  }
}