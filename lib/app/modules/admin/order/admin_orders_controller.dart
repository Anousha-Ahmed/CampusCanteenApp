import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/admin_order_model.dart';
import '../../../data/services/admin_order_service.dart';
import 'widgets/order_details_sheet.dart';

class AdminOrdersController extends GetxController {
  final _service = AdminOrderService();

  final orders = <AdminOrderModel>[].obs;
  final isLoading = true.obs;
  StreamSubscription? _sub;

  List<AdminOrderModel> get newOrders =>
      orders.where((o) => o.isNew).toList();
  int get totalReceived => orders.length;
  int get totalCompleted => orders.where((o) => o.isDelivered).length;

  @override
  void onInit() {
    super.onInit();
    _sub = _service.watchAll().listen(
      (list) {
        orders.assignAll(list);
        isLoading.value = false;
      },
      onError: (_) => isLoading.value = false,
    );
  }

  Future<void> setStatus(AdminOrderModel o, String status) async {
    try {
      await _service.updateStatus(o.id, status);
      Get.snackbar('Order updated', 'Order #${o.id} updated',
          snackPosition: SnackPosition.BOTTOM);
    } catch (_) {
      Get.snackbar('Update failed', 'Please try again',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  void confirmCancel(AdminOrderModel o) {
    Get.dialog(AlertDialog(
      title: const Text('Cancel Order'),
      content: Text('Cancel order #${o.id}?'),
      actions: [
        TextButton(onPressed: Get.back, child: const Text('No')),
        TextButton(
          onPressed: () {
            Get.back();
            setStatus(o, 'cancelled');
          },
          child:
              const Text('Yes, cancel', style: TextStyle(color: Colors.red)),
        ),
      ],
    ));
  }

  void openDetails(AdminOrderModel o) {
    Get.bottomSheet(
      OrderDetailsSheet(
        order: o,
        onAccept: o.isNew
            ? () {
                Get.back();
                setStatus(o, 'preparing');
              }
            : null,
        onDeliver: o.isPreparing
            ? () {
                Get.back();
                setStatus(o, 'delivered');
              }
            : null,
        onCancel: (o.isNew || o.isPreparing)
            ? () {
                Get.back();
                confirmCancel(o);
              }
            : null,
      ),
      isScrollControlled: true,
    );
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}