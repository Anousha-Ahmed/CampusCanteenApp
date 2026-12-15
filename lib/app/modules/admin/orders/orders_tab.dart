import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/screen_header.dart';
import '../admin_shell_controller.dart';
import 'admin_orders_controller.dart';
import 'widgets/order_list_card.dart';

class OrdersTab extends GetView<AdminOrdersController> {
  const OrdersTab({super.key});

  static const _labels = ['Day', 'Week', 'Month'];

  Widget _periodTabs() {
    return Obx(() => Container(
          height: 34,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: List.generate(_labels.length, (i) {
              final selected = controller.period.value == i;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => controller.setPeriod(i),
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    alignment: Alignment.center,
                    child: Text(_labels[i],
                        style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: selected
                                ? Colors.white
                                : AppColors.textDark)),
                  ),
                ),
              );
            }),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    final shell = Get.find<AdminShellController>();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          child: ScreenHeader(title: 'Orders', onBack: () => shell.changeTab(0)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: _periodTabs(),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            final list = controller.periodOrders;
            if (list.isEmpty) {
              return Center(
                child: Text('No orders in this period',
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.textGrey)),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => OrderListCard(
                order: list[i],
                onView: () => controller.openDetails(list[i]),
              ),
            );
          }),
        ),
      ],
    );
  }
}