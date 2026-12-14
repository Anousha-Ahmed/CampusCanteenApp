import 'package:get/get.dart';
import 'deal_form_controller.dart';

class DealFormBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => DealFormController());
}