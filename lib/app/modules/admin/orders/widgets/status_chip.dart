import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/models/admin_order_model.dart';

class StatusChip extends StatelessWidget {
  final AdminOrderModel order;
  const StatusChip({super.key, required this.order});

  Color get _color {
    switch (order.status) {
      case 'preparing':
        return const Color(0xFF1565C0);
      case 'delivered':
        return const Color(0xFF2E7D32);
      case 'cancelled':
        return Colors.red;
      default:
        return const Color(0xFFF5A700);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(order.statusLabel,
          style: GoogleFonts.poppins(
              fontSize: 8, fontWeight: FontWeight.w600, color: _color)),
    );
  }
}