import 'package:get/get.dart';

import 'categories/admin_categories_controller.dart';
import 'admin_shell_controller.dart';
import 'orders/admin_orders_controller.dart';

class AdminBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdminShellController());
    Get.lazyPut(() => AdminOrdersController());
    Get.lazyPut(() => AdminCategoriesController());
  }
}