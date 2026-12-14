import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/custom_search_field.dart';
import '../../../widgets/screen_header.dart';
import 'admin_category_items_controller.dart';
import 'widgets/menu_item_card.dart';

class AdminCategoryItemsScreen extends GetView<AdminCategoryItemsController> {
  const AdminCategoryItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 12),
              ScreenHeader(
                title: controller.category.name,
                trailing: GestureDetector(
                  onTap: controller.openAddOptions,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.add,
                        size: 18, color: AppColors.primary),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CustomSearchField(
                hint: 'Search Your Favorite here',
                controller: controller.searchController,
                onChanged: controller.onSearch,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final list = controller.filtered;
                  if (list.isEmpty) {
                    return Center(
                      child: Text(
                          controller.items.isEmpty
                              ? 'No items yet. Tap + to add one'
                              : 'No item found',
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: AppColors.textGrey)),
                    );
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: list.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (_, i) => MenuItemCard(
                      item: list[i],
                      onEdit: () => controller.edit(list[i]),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}