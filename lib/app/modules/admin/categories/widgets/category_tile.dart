import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/admin_category_model.dart';

class CategoryTile extends StatelessWidget {
  final AdminCategoryModel category;
  final VoidCallback? onTap;
  const CategoryTile({super.key, required this.category, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFE3F0EF),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(category.name,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 10, color: AppColors.textDark)),
              const SizedBox(height: 6),
              Text('${category.itemCount}',
                  style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textDark)),
              Text('items',
                  style: GoogleFonts.poppins(
                      fontSize: 10, color: AppColors.textDark)),
            ],
          ),
        ),
      ),
    );
  }
}