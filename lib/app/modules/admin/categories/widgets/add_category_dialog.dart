import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../widgets/custom_button.dart';

class AddCategoryDialog extends StatelessWidget {
  final TextEditingController nameController;
  final RxBool isSaving;
  final VoidCallback onSave;

  const AddCategoryDialog({
    super.key,
    required this.nameController,
    required this.isSaving,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Adding New Category',
                style: GoogleFonts.poppins(
                    fontSize: 11, color: AppColors.textDark)),
            const SizedBox(height: 14),
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              onSubmitted: (_) => onSave(),
              style: GoogleFonts.poppins(fontSize: 12),
              decoration: InputDecoration(
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: const BorderSide(color: AppColors.border)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: const BorderSide(color: AppColors.primary)),
              ),
            ),
            const SizedBox(height: 16),
            Obx(() => CustomButton(
                  text: 'Save',
                  height: 36,
                  isLoading: isSaving.value,
                  onPressed: onSave,
                )),
          ],
        ),
      ),
    );
  }
}