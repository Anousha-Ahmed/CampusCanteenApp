import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/admin_order_model.dart';
import 'order_status_badge.dart';

class OrderListCard extends StatelessWidget {
  final AdminOrderModel order;
  final VoidCallback onView;
  const OrderListCard({super.key, required this.order, required this.onView});

  TextStyle get _label =>
      GoogleFonts.poppins(fontSize: 8, color: AppColors.textGrey);
  TextStyle get _value => GoogleFonts.poppins(
      fontSize: 8, fontWeight: FontWeight.w600, color: AppColors.textDark);

  String get _expectedDate {
    final d =
        order.createdAt.add(Duration(minutes: order.expectedMins));
    String t(int n) => n.toString().padLeft(2, '0');
    return '${t(d.day)}-${t(d.month)}-${d.year}';
  }

  Widget _pair(String label, String value) => Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: _label),
            const SizedBox(width: 10),
            Text(value, style: _value),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onView,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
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
                        fontSize: 10, color: AppColors.textDark),
                    children: [
                      const TextSpan(text: 'Order ID '),
                      TextSpan(
                          text: '#${order.id}',
                          style: const TextStyle(color: AppColors.accent)),
                    ],
                  ),
                ),
                OrderStatusBadge(order: order),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.dateText, style: _label),
                    _pair('Quantity', '${order.itemCount}'),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _pair('Expected Delivery', _expectedDate),
                    _pair('Total Amount', Formatters.price(order.total)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: Text('View Details',
                  style: GoogleFonts.poppins(
                      fontSize: 8,
                      color: const Color(0xFF2E9E4F),
                      decoration: TextDecoration.underline,
                      decorationColor: const Color(0xFF2E9E4F))),
            ),
          ],
        ),
      ),
    );
  }
}