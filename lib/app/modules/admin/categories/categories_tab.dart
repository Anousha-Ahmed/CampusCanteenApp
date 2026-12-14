import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/custom_search_field.dart';
import '../../../widgets/screen_header.dart';
import '../admin_shell_controller.dart';
import 'admin_categories_controller.dart';
import 'widgets/category_tile.dart';

class CategoriesTab extends GetView<AdminCategoriesController> {
  const CategoriesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = Get.find<AdminShellController>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 12),
          ScreenHeader(
            title: 'Categories',
            onBack: () => shell.changeTab(0),
            trailing: GestureDetector(
              onTap: controller.openAddDialog,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(6),
                ),
                child:
                    const Icon(Icons.add, size: 18, color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(height: 16),
          CustomSearchField(
            hint: 'Search Your Favorite here',
            controller: controller.searchController,
            onChanged: controller.onSearch,
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              final list = controller.filtered;
              if (list.isEmpty) {
                return Center(
                  child: Text(
                      controller.all.isEmpty
                          ? 'No categories yet. Tap + to add one'
                          : 'No category found',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.textGrey)),
                );
              }
              return GridView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: list.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.45,
                ),
                itemBuilder: (_, i) => CategoryTile(
                  category: list[i],
                  onTap: () => controller.openCategory(list[i]),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
