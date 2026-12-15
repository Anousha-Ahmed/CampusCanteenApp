import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/models/admin_order_model.dart';

class OrderStatusBadge extends StatelessWidget {
  final AdminOrderModel order;
  const OrderStatusBadge({super.key, required this.order});

  Color get _color {
    switch (order.status) {
      case 'preparing':
        return const Color(0xFFF5B400);
      case 'delivered':
        return const Color(0xFF2E9E4F);
      case 'cancelled':
        return const Color(0xFFF44336);
      default:
        return const Color(0xFF1B5FD1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 52),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(order.statusLabel,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
              fontSize: 9, fontWeight: FontWeight.w600, color: Colors.white)),
    );
  }
}