import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../admin_shell_controller.dart';
import '../orders/admin_orders_controller.dart';
import '../orders/widgets/admin_order_card.dart';
import 'widgets/admin_header.dart';
import 'widgets/stat_card.dart';

class DashboardTab extends GetView<AdminOrdersController> {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = Get.find<AdminShellController>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => AdminHeader(
                name: shell.user.value?.fullName ?? 'Admin',
                photoBase64: shell.user.value?.photoBase64 ?? '',
                onMenuTap: shell.openDrawer,
              )),
          const SizedBox(height: 16),
          Obx(() => Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Total Received\nOrders',
                      value: '${controller.totalReceived}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: 'Total Completed\nOrders',
                      value: '${controller.totalCompleted}',
                    ),
                  ),
                ],
              )),
          const SizedBox(height: 18),
          Text('New Orders',
              style: GoogleFonts.poppins(
                  fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              final list = controller.newOrders;
              if (list.isEmpty) {
                return Center(
                  child: Text('No new orders',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.textGrey)),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => AdminOrderCard(
                  order: list[i],
                  onView: () => controller.openDetails(list[i]),
                  onCancel: () => controller.confirmCancel(list[i]),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}