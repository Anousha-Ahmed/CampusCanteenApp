import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/admin_order_model.dart';
import 'status_chip.dart';

class AdminOrderCard extends StatelessWidget {
  final AdminOrderModel order;
  final VoidCallback onView;
  final VoidCallback? onCancel; // null ho to Cancel button nahi dikhta
  final bool showStatus;

  const AdminOrderCard({
    super.key,
    required this.order,
    required this.onView,
    this.onCancel,
    this.showStatus = false,
  });

  TextStyle get _label =>
      GoogleFonts.poppins(fontSize: 9, color: AppColors.textGrey);
  TextStyle get _value => GoogleFonts.poppins(
      fontSize: 9, fontWeight: FontWeight.w600, color: AppColors.textDark);

  Widget _pair(String label, String value) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: _label),
            const SizedBox(width: 12),
            Text(value, style: _value),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: AppColors.textDark),
                  children: [
                    const TextSpan(text: 'Order ID '),
                    TextSpan(
                        text: '#${order.id}',
                        style: const TextStyle(color: AppColors.accent)),
                  ],
                ),
              ),
              Row(
                children: [
                  if (showStatus) ...[
                    StatusChip(order: order),
                    const SizedBox(width: 8),
                  ],
                  Text(order.timeText, style: _label),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.dateText, style: _label),
                  _pair('Items', '${order.itemCount}'),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _pair('Expected Delivery', '${order.expectedMins} Mins'),
                  _pair('Total Amount', Formatters.price(order.total)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              if (onCancel != null) ...[
                Expanded(
                  child: SizedBox(
                    height: 30,
                    child: OutlinedButton(
                      onPressed: onCancel,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6)),
                      ),
                      child: Text('Cancel',
                          style: GoogleFonts.poppins(fontSize: 10)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: onView,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      elevation: 0,
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text('View Order',
                        style: GoogleFonts.poppins(
                            fontSize: 10, color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}