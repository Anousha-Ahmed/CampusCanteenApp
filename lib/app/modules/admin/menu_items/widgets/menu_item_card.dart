import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/menu_item_model.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItemModel item;
  final VoidCallback onEdit;
  const MenuItemCard({super.key, required this.item, required this.onEdit});

  Widget _photo() {
    if (item.photoBase64.isEmpty) {
      return Container(
        color: const Color(0xFFF1F1F1),
        child: const Center(
            child: Icon(Icons.fastfood, size: 36, color: Colors.orange)),
      );
    }
    return Image.memory(
      base64Decode(item.photoBase64),
      fit: BoxFit.cover,
      width: double.infinity,
      gaplessPlayback: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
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
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(width: double.infinity, child: _photo()),
            ),
          ),
          const SizedBox(height: 6),
          Text(item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textDark)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(Formatters.price(item.finalPrice),
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary)),
              if (item.hasDiscount) ...[
                const SizedBox(width: 5),
                Text(Formatters.price(item.price),
                    style: GoogleFonts.poppins(
                        fontSize: 8,
                        color: AppColors.textGrey,
                        decoration: TextDecoration.lineThrough)),
              ],
              const Spacer(),
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                      color: Color(0xFFD9ECEA), shape: BoxShape.circle),
                  child: const Icon(Icons.edit,
                      size: 12, color: AppColors.primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}