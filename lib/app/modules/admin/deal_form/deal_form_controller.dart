import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/photo_helper.dart';
import '../../../data/models/menu_item_model.dart';
import '../../../data/services/menu_service.dart';
import 'widgets/item_picker_sheet.dart';

class DealFormController extends GetxController {
  final _service = MenuService();

  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final discountController = TextEditingController();

  final allItems = <MenuItemModel>[].obs;
  final selected = <MenuItemModel>[].obs;
  final pickedBytes = Rxn<Uint8List>();
  String? _photo;
  final isLoading = false.obs;
  StreamSubscription? _sub;

  String get selectedText =>
      selected.isEmpty ? '' : selected.map((e) => e.name).join(', ');

  @override
  void onInit() {
    super.onInit();
    _sub = _service.watchAll().listen(allItems.assignAll, onError: (_) {});
  }

  Future<void> pickImage() async {
    final bytes = await PhotoHelper.pickFromGallery();
    if (bytes == null) return;
    pickedBytes.value = bytes;
    _photo = base64Encode(bytes);
  }

  void openPicker() {
    Get.bottomSheet(
      ItemPickerSheet(items: allItems, selected: selected, onToggle: toggle),
      isScrollControlled: true,
    );
  }

  void toggle(MenuItemModel m) {
    if (selected.any((e) => e.id == m.id)) {
      selected.removeWhere((e) => e.id == m.id);
    } else {
      selected.add(m);
    }
    // Price items ke total se bhar jati hai, aap baad mein badal sakti hain
    priceController.text =
        selected.fold<int>(0, (s, e) => s + e.finalPrice).toString();
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    if (_photo == null) {
      Get.snackbar('Photo required', 'Please select a photo',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    if (selected.isEmpty) {
      Get.snackbar('Items required', 'Please select at least one item',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;
    try {
      final price = int.parse(priceController.text.trim());
      final discount = int.tryParse(discountController.text.trim()) ?? 0;
      await _service.addDeal({
        'title': titleController.text.trim(),
        'itemIds': selected.map((e) => e.id).toList(),
        'itemNames': selected.map((e) => e.name).toList(),
        'price': price,
        'discount': discount,
        'finalPrice': (price * (100 - discount) / 100).round(),
        'photoBase64': _photo,
        'active': true,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });
      Get.back();
      Get.snackbar('Deal created', '${titleController.text.trim()} is live',
          snackPosition: SnackPosition.BOTTOM);
    } catch (_) {
      Get.snackbar('Save failed', 'Something went wrong, try again',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _sub?.cancel();
    titleController.dispose();
    priceController.dispose();
    discountController.dispose();
    super.onClose();
  }
}