import 'package:get/get.dart';

import '../../data/services/auth_service.dart';
import '../../routes/app_routes.dart';

class SplashController extends GetxController {
  final _auth = AuthService();

  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(seconds: 3), () async {
      if (_auth.currentUser == null) {
        Get.offAllNamed(AppRoutes.signIn);
        return;
      }
      final admin = await _auth.isAdmin();
      Get.offAllNamed(admin ? AppRoutes.adminHome : AppRoutes.home);
    });
  }
}