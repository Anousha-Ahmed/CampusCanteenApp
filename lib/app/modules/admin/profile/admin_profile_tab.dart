import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/profile_avatar.dart';
import '../admin_shell_controller.dart';

class AdminProfileTab extends GetView<AdminShellController> {
  const AdminProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Obx(() {
        final u = controller.user.value;
        return Column(
          children: [
            const SizedBox(height: 40),
            ProfileAvatar(photoBase64: u?.photoBase64 ?? '', size: 90),
            const SizedBox(height: 14),
            Text(u?.fullName ?? 'Admin',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary)),
            const SizedBox(height: 4),
            Text(u?.phone ?? '',
                style: GoogleFonts.poppins(
                    fontSize: 12, color: AppColors.textGrey)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFE4F1F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('Admin',
                  style: GoogleFonts.poppins(
                      fontSize: 10, color: AppColors.primary)),
            ),
            const Spacer(),
            CustomButton(text: 'Sign Out', onPressed: controller.logout),
            const SizedBox(height: 24),
          ],
        );
      }),
    );
  }
}