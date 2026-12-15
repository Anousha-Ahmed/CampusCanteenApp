import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/user_model.dart';
import '../../data/services/auth_service.dart';
import '../../routes/app_routes.dart';

class AdminShellController extends GetxController {
  final _auth = AuthService();

  final index = 0.obs;
  final user = Rxn<UserModel>();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  void openDrawer() => scaffoldKey.currentState?.openDrawer();

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  Future<void> loadUser() async {
    user.value = await _auth.getCurrentUserData();
  }

  void changeTab(int i) => index.value = i;

  void logout() {
    Get.dialog(AlertDialog(
      title: const Text('Log Out'),
      content: const Text('Are you sure you want to log out?'),
      actions: [
        TextButton(onPressed: Get.back, child: const Text('Cancel')),
        TextButton(
          onPressed: () async {
            Get.back();
            await _auth.signOut();
            Get.offAllNamed(AppRoutes.signIn);
          },
          child: const Text('Log Out', style: TextStyle(color: Colors.red)),
        ),
      ],
    ));
  }
}
