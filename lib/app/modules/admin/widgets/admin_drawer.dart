import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../routes/app_routes.dart';
import '../../../widgets/profile_avatar.dart';
import '../admin_shell_controller.dart';

class AdminDrawer extends GetView<AdminShellController> {
  const AdminDrawer({super.key});

  Widget _item(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 14),
            Text(label,
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.white)),
          ],
        ),
      ),
    );
  }

  void _soon(String label) {
    Get.back();
    Get.snackbar(label, 'Coming soon', snackPosition: SnackPosition.BOTTOM);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.72,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF14A39C), Color(0xFF0B7E78)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Obx(() {
                  final u = controller.user.value;
                  return Row(
                    children: [
                      ProfileAvatar(
                          photoBase64: u?.photoBase64 ?? '', size: 48),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(u?.fullName ?? 'Admin',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white)),
                            Text(u?.country ?? '',
                                style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    color: Colors.white.withOpacity(0.8))),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
              _item(Icons.local_offer_outlined, 'Deals', () {
                Get.back();
                Get.toNamed(AppRoutes.adminDealForm);
              }),
              _item(Icons.pedal_bike, 'Riders', () => _soon('Riders')),
              _item(Icons.feedback_outlined, 'Feedbacks',
                  () => _soon('Feedbacks')),
              _item(Icons.settings, 'Setting', () => _soon('Setting')),
              const Spacer(),
              Divider(color: Colors.white.withOpacity(0.5), height: 1),
              _item(Icons.logout, 'Log Out', () {
                Get.back();
                controller.logout();
              }),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}