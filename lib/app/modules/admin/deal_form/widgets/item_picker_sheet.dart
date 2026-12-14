import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/menu_item_model.dart';
import '../../../../widgets/custom_button.dart';

class ItemPickerSheet extends StatelessWidget {
  final RxList<MenuItemModel> items;
  final RxList<MenuItemModel> selected;
  final void Function(MenuItemModel) onToggle;

  const ItemPickerSheet({
    super.key,
    required this.items,
    required this.selected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Select Items',
                style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Flexible(
              child: Obx(() {
                if (items.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text('No menu items yet. Add menu items first',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: AppColors.textGrey)),
                  );
                }
                return ListView(
                  shrinkWrap: true,
                  children: [
                    for (final m in items)
                      CheckboxListTile(
                        dense: true,
                        activeColor: AppColors.primary,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: selected.any((e) => e.id == m.id),
                        onChanged: (_) => onToggle(m),
                        title: Text(m.name,
                            style: GoogleFonts.poppins(fontSize: 12)),
                        subtitle: Text(
                            '${m.categoryName}  •  ${Formatters.price(m.finalPrice)}',
                            style: GoogleFonts.poppins(
                                fontSize: 10, color: AppColors.textGrey)),
                      ),
                  ],
                );
              }),
            ),
            const SizedBox(height: 8),
            CustomButton(text: 'Done', onPressed: Get.back),
          ],
        ),
      ),
    );
  }
}