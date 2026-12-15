import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/admin_bottom_nav.dart';
import 'admin_shell_controller.dart';
import 'categories/categories_tab.dart';
import 'dashboard/dashboard_tab.dart';
import 'orders/orders_tab.dart';
import 'profile/admin_profile_tab.dart';
import 'widgets/admin_drawer.dart';

class AdminShellScreen extends GetView<AdminShellController> {
  const AdminShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      drawer: const AdminDrawer(),
      body: SafeArea(
        child: Obx(() => IndexedStack(
              index: controller.index.value,
              children: const [
                DashboardTab(),
                CategoriesTab(),
                OrdersTab(),
                AdminProfileTab(),
              ],
            )),
      ),
      bottomNavigationBar: Obx(() => AdminBottomNav(
            currentIndex: controller.index.value,
            onTap: controller.changeTab,
          )),
    );
  }
}