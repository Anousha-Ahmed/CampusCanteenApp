import 'package:get/get.dart';
import 'order_details_controller.dart';

class AdminOrderDetailsBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => AdminOrderDetailsController());
}