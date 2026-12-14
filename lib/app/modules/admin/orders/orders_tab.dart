import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/screen_header.dart';
import '../admin_shell_controller.dart';
import 'admin_orders_controller.dart';
import 'widgets/admin_order_card.dart';

class OrdersTab extends GetView<AdminOrdersController> {
  const OrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = Get.find<AdminShellController>();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: ScreenHeader(title: 'Orders', onBack: () => shell.changeTab(0)),
        ),
        Expanded(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = controller.orders.toList();
            if (list.isEmpty) {
              return Center(
                child: Text('No orders yet',
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.textGrey)),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => AdminOrderCard(
                order: list[i],
                showStatus: true,
                onView: () => controller.openDetails(list[i]),
              ),
            );
          }),
        ),
      ],
    );
  }
}