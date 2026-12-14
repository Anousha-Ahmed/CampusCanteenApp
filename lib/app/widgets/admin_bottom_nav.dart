import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';

class AdminBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const AdminBottomNav(
      {super.key, required this.currentIndex, required this.onTap});

  static const _items = [
    (Icons.grid_view_rounded, 'Dashboard'),
    (Icons.category_outlined, 'Categories'),
    (Icons.receipt_long_outlined, 'Orders'),
    (Icons.person_outline, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, -2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (i) {
          final selected = i == currentIndex;
          final color = selected ? AppColors.primary : AppColors.textGrey;
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onTap(i),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(_items[i].$1, color: color, size: 24),
                const SizedBox(height: 2),
                Text(_items[i].$2,
                    style: GoogleFonts.poppins(fontSize: 9, color: color)),
              ],
            ),
          );
        }),
      ),
    );
  }
}