import 'package:get/get.dart';
import 'admin_category_items_controller.dart';

class AdminCategoryItemsBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => AdminCategoryItemsController());
}