import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/photo_helper.dart';
import '../../../data/models/admin_category_model.dart';
import '../../../data/models/menu_item_model.dart';
import '../../../data/services/menu_service.dart';
import '../categories/admin_categories_controller.dart';

class MenuFormController extends GetxController {
  final _service = MenuService();
  final _cats = Get.find<AdminCategoriesController>();

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final discountController = TextEditingController();

  late final AdminCategoryModel category;
  MenuItemModel? editing;

  final selectedCategoryId = RxnString();
  final pickedBytes = Rxn<Uint8List>();
  String? _newPhoto;
  final isLoading = false.obs;

  bool get isEdit => editing != null;
  String get currentPhoto => editing?.photoBase64 ?? '';
  List<AdminCategoryModel> get categories => _cats.all.toList();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    category = args['category'] as AdminCategoryModel;
    editing = args['item'] as MenuItemModel?;
    selectedCategoryId.value = editing?.categoryId ?? category.id;

    final e = editing;
    if (e != null) {
      nameController.text = e.name;
      priceController.text = e.price.toString();
      discountController.text = e.discount == 0 ? '' : e.discount.toString();
    }
  }

  Future<void> pickImage() async {
    final bytes = await PhotoHelper.pickFromGallery();
    if (bytes == null) return;
    pickedBytes.value = bytes;
    _newPhoto = base64Encode(bytes);
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    if (!isEdit && _newPhoto == null) {
      Get.snackbar('Photo required', 'Please select a photo',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    final catId = selectedCategoryId.value;
    final cat = _cats.all.firstWhereOrNull((c) => c.id == catId);
    if (cat == null) {
      Get.snackbar('Category', 'Please select a category',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;
    try {
      final item = MenuItemModel(
        id: editing?.id ?? '',
        name: nameController.text.trim(),
        categoryId: cat.id,
        categoryName: cat.name,
        price: int.parse(priceController.text.trim()),
        discount: int.tryParse(discountController.text.trim()) ?? 0,
        photoBase64: _newPhoto ?? currentPhoto,
        createdAt:
            editing?.createdAt ?? DateTime.now().millisecondsSinceEpoch,
      );
      if (isEdit) {
        await _service.update(editing!, item);
      } else {
        await _service.add(item);
      }
      Get.back();
      Get.snackbar(isEdit ? 'Menu updated' : 'Menu added',
          '${item.name} has been saved',
          snackPosition: SnackPosition.BOTTOM);
    } catch (_) {
      Get.snackbar('Save failed', 'Something went wrong, try again',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void confirmDelete() {
    final e = editing;
    if (e == null) return;
    Get.dialog(AlertDialog(
      title: const Text('Delete Menu'),
      content: Text('Delete "${e.name}"?'),
      actions: [
        TextButton(onPressed: Get.back, child: const Text('Cancel')),
        TextButton(
          onPressed: () async {
            Get.back(); // dialog
            try {
              await _service.delete(e);
              Get.back(); // form screen
              Get.snackbar('Menu deleted', '${e.name} has been removed',
                  snackPosition: SnackPosition.BOTTOM);
            } catch (_) {
              Get.snackbar('Delete failed', 'Please try again',
                  snackPosition: SnackPosition.BOTTOM);
            }
          },
          child: const Text('Delete', style: TextStyle(color: Colors.red)),
        ),
      ],
    ));
  }

  @override
  void onClose() {
    nameController.dispose();
    priceController.dispose();
    discountController.dispose();
    super.onClose();
  }
}