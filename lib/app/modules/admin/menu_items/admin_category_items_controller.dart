import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/models/admin_category_model.dart';
import '../../../data/models/menu_item_model.dart';
import '../../../data/services/menu_service.dart';
import '../../../routes/app_routes.dart';

class AdminCategoryItemsController extends GetxController {
  final _service = MenuService();

  late final AdminCategoryModel category;
  final searchController = TextEditingController();

  final items = <MenuItemModel>[].obs;
  final query = ''.obs;
  final isLoading = true.obs;
  StreamSubscription? _sub;

  List<MenuItemModel> get filtered {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return items.toList();
    return items.where((e) => e.name.toLowerCase().contains(q)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    category = Get.arguments as AdminCategoryModel;
    _sub = _service.watchByCategory(category.id).listen(
      (list) {
        items.assignAll(list);
        isLoading.value = false;
      },
      onError: (_) => isLoading.value = false,
    );
  }

  void onSearch(String v) => query.value = v;

  void edit(MenuItemModel item) => Get.toNamed(AppRoutes.adminMenuForm,
      arguments: {'category': category, 'item': item});

  /// + dabane par: Menu add karein ya Deal banayein
  void openAddOptions() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.restaurant_menu),
                title: Text('Add New Menu',
                    style: GoogleFonts.poppins(fontSize: 14)),
                onTap: () {
                  Get.back();
                  Get.toNamed(AppRoutes.adminMenuForm,
                      arguments: {'category': category});
                },
              ),
              ListTile(
                leading: const Icon(Icons.local_offer_outlined),
                title: Text('Create a Deal',
                    style: GoogleFonts.poppins(fontSize: 14)),
                onTap: () {
                  Get.back();
                  Get.toNamed(AppRoutes.adminDealForm);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onClose() {
    _sub?.cancel();
    searchController.dispose();
    super.onClose();
  }
}