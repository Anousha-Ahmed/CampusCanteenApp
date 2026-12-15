import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/admin_order_model.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/screen_header.dart';
import '../../order_summary/widgets/summary_row.dart';
import '../orders/widgets/order_status_badge.dart';
import 'order_details_controller.dart';

class AdminOrderDetailsScreen extends GetView<AdminOrderDetailsController> {
  const AdminOrderDetailsScreen({super.key});

  Widget _actions(AdminOrderModel o) {
    if (!(o.isNew || o.isPreparing)) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: Color(0xFFF4F4F4),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (o.isNew)
              CustomButton(
                  text: 'Accept Order', onPressed: () => controller.accept(o)),
            if (o.isPreparing)
              CustomButton(
                  text: 'Mark Delivered',
                  onPressed: () => controller.deliver(o)),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: OutlinedButton(
                onPressed: () => controller.cancel(o),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Cancel Order',
                    style: GoogleFonts.poppins(fontSize: 14)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: ScreenHeader(title: 'Order Summary'),
            ),
            Expanded(
              child: Obx(() {
                final o = controller.order;
                if (o == null) {
                  return Center(
                    child: Text('Order not found',
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: AppColors.textGrey)),
                  );
                }
                return ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: GoogleFonts.poppins(
                                fontSize: 10, color: AppColors.textDark),
                            children: [
                              const TextSpan(text: 'Order ID '),
                              TextSpan(
                                  text: '#${o.id}',
                                  style: const TextStyle(
                                      color: AppColors.accent)),
                            ],
                          ),
                        ),
                        OrderStatusBadge(order: o),
                      ],
                    ),
                    const SizedBox(height: 10),
                    for (final it in o.items) ...[
                      SummaryRow(
                        title: '${it.name} (${it.quantity})',
                        amount: Formatters.price(it.price * it.quantity),
                      ),
                      const SizedBox(height: 8),
                    ],
                    SummaryRow(
                      title: 'Delivery Charges',
                      amount: Formatters.price(o.deliveryCharges),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Add Delivery Address',
                              style: GoogleFonts.poppins(
                                  fontSize: 9, color: AppColors.textGrey)),
                          const SizedBox(height: 4),
                          Text(o.address,
                              style: GoogleFonts.poppins(
                                  fontSize: 9, color: AppColors.textGrey)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Delivery Instructions',
                        style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textDark)),
                    const SizedBox(height: 6),
                    Text(
                        o.instructions.isEmpty
                            ? 'No instructions'
                            : o.instructions,
                        style: GoogleFonts.poppins(
                            fontSize: 9,
                            height: 1.6,
                            color: AppColors.textGrey)),
                    const SizedBox(height: 26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total',
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary)),
                        Text(Formatters.price(o.total),
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }),
            ),
            Obx(() {
              final o = controller.order;
              return o == null ? const SizedBox.shrink() : _actions(o);
            }),
          ],
        ),
      ),
    );
  }
}