import 'package:get/get.dart';

import '../../../data/models/admin_order_model.dart';
import '../orders/admin_orders_controller.dart';

class AdminOrderDetailsController extends GetxController {
  final _orders = Get.find<AdminOrdersController>();
  late final String orderId;

  AdminOrderModel? get order =>
      _orders.orders.firstWhereOrNull((o) => o.id == orderId);

  @override
  void onInit() {
    super.onInit();
    orderId = Get.arguments as String;
  }

  void accept(AdminOrderModel o) => _orders.setStatus(o, 'preparing');
  void deliver(AdminOrderModel o) => _orders.setStatus(o, 'delivered');
  void cancel(AdminOrderModel o) => _orders.confirmCancel(o);
}