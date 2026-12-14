import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/admin_order_model.dart';
import '../../../../widgets/custom_button.dart';
import 'status_chip.dart';

class OrderDetailsSheet extends StatelessWidget {
  final AdminOrderModel order;
  final VoidCallback? onAccept;
  final VoidCallback? onDeliver;
  final VoidCallback? onCancel;

  const OrderDetailsSheet({
    super.key,
    required this.order,
    this.onAccept,
    this.onDeliver,
    this.onCancel,
  });

  Widget _row(String label, String value, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(label,
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: AppColors.textGrey)),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(value,
                  textAlign: TextAlign.right,
                  style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
                      color: bold ? AppColors.primary : AppColors.textDark)),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4)),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Order #${order.id}',
                      style: GoogleFonts.poppins(
                          fontSize: 14, fontWeight: FontWeight.w600)),
                  StatusChip(order: order),
                ],
              ),
              Text('${order.dateText}  ${order.timeText}',
                  style: GoogleFonts.poppins(
                      fontSize: 10, color: AppColors.textGrey)),
              const Divider(height: 22),
              for (final it in order.items)
                _row('${it.quantity} x ${it.name}',
                    Formatters.price(it.price * it.quantity)),
              const Divider(height: 22),
              _row('Subtotal', Formatters.price(order.subtotal)),
              _row('Delivery Charges', Formatters.price(order.deliveryCharges)),
              _row('Total', Formatters.price(order.total), bold: true),
              const Divider(height: 22),
              _row('Payment', order.paymentMethod),
              _row('Address', order.address),
              if (order.instructions.isNotEmpty)
                _row('Instructions', order.instructions),
              const SizedBox(height: 16),
              if (onAccept != null)
                CustomButton(text: 'Accept Order', onPressed: onAccept),
              if (onDeliver != null)
                CustomButton(text: 'Mark Delivered', onPressed: onDeliver),
              if (onCancel != null) ...[
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: OutlinedButton(
                    onPressed: onCancel,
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
            ],
          ),
        ),
      ),
    );
  }
}