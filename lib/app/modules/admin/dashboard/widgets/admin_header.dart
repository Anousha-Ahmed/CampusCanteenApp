import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../widgets/profile_avatar.dart';

class AdminHeader extends StatelessWidget {
  final String name;
  final String photoBase64;
  const AdminHeader({super.key, required this.name, this.photoBase64 = ''});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ProfileAvatar(photoBase64: photoBase64, size: 40),
        const SizedBox(width: 10),
        Expanded(
          child: Text(name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary)),
        ),
        const Icon(Icons.notifications, size: 24, color: Colors.black),
      ],
    );
  }
}