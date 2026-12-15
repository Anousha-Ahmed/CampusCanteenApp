import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';

/// Dotted border wala "Select Files / Upload Photo" box.
/// Photo chun li ho to wahi dikhata hai.
class PhotoPickerBox extends StatelessWidget {
  final Uint8List? bytes;
  final String photoBase64;
  final VoidCallback onTap;
  final double height;
  final String label;

  const PhotoPickerBox({
    super.key,
    this.bytes,
    this.photoBase64 = '',
    required this.onTap,
    this.height = 130,
    this.label = 'Select Files',
  });

  @override
  Widget build(BuildContext context) {
    ImageProvider? provider;
    if (bytes != null) {
      provider = MemoryImage(bytes!);
    } else if (photoBase64.isNotEmpty) {
      provider = MemoryImage(base64Decode(photoBase64));
    }

    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: _DashedBorderPainter(),
        child: Container(
          height: height,
          width: double.infinity,
          alignment: Alignment.center,
          child: provider != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image(
                      image: provider,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: height,
                      gaplessPlayback: true),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.image_outlined,
                        size: 24, color: AppColors.textGrey),
                    const SizedBox(height: 4),
                    Text(label,
                        style: GoogleFonts.poppins(
                            fontSize: 10, color: AppColors.textGrey)),
                  ],
                ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFBDBDBD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
          Offset.zero & size, const Radius.circular(4)));
    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
        d += 9;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}