import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../../data/models/admin_category_model.dart';
import '../../../data/services/category_service.dart';
import 'widgets/add_category_dialog.dart';

class AdminCategoriesController extends GetxController {
  final _service = CategoryService();

  final searchController = TextEditingController();
  final nameController = TextEditingController();

  final all = <AdminCategoryModel>[].obs;
  final query = ''.obs;
  final isLoading = true.obs;
  final isSaving = false.obs;
  StreamSubscription? _sub;

  List<AdminCategoryModel> get filtered {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return all.toList();
    return all.where((c) => c.name.toLowerCase().contains(q)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    _sub = _service.watch().listen(
      (list) {
        all.assignAll(list);
        isLoading.value = false;
      },
      onError: (_) => isLoading.value = false,
    );
  }

  void onSearch(String v) => query.value = v;

  void openAddDialog() {
    nameController.clear();
    Get.dialog(AddCategoryDialog(
      nameController: nameController,
      isSaving: isSaving,
      onSave: saveCategory,
    ));
  }

  Future<void> saveCategory() async {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      Get.snackbar('Name required', 'Please enter a category name',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    if (all.any((c) => c.name.toLowerCase() == name.toLowerCase())) {
      Get.snackbar('Already exists', 'This category is already added',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    isSaving.value = true;
    try {
      await _service.add(name);
      Get.back();
      Get.snackbar('Category added', '$name has been added',
          snackPosition: SnackPosition.BOTTOM);
    } catch (_) {
      Get.snackbar('Save failed', 'Something went wrong, try again',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSaving.value = false;
    }
  }
  void openCategory(AdminCategoryModel c) =>
    Get.toNamed(AppRoutes.adminCategoryItems, arguments: c);

  @override
  void onClose() {
    _sub?.cancel();
    searchController.dispose();
    nameController.dispose();
    super.onClose();
  }
}