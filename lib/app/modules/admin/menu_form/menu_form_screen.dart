import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/menu_validators.dart';
import '../../../core/utils/validators.dart';
import '../../../widgets/bottom_action_bar.dart';
import '../../../widgets/custom_dropdown.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/photo_picker_box.dart';
import '../../../widgets/screen_header.dart';
import 'menu_form_controller.dart';

class MenuFormScreen extends GetView<MenuFormController> {
  const MenuFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: ScreenHeader(
                title: controller.isEdit ? 'Edit Menu' : 'Add New Menu',
                trailing: controller.isEdit
                    ? GestureDetector(
                        onTap: controller.confirmDelete,
                        child: const Icon(Icons.delete_outline,
                            color: Colors.red, size: 22),
                      )
                    : null,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      Text(
                          'Add Details of the Menu, listing as much as you can',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontSize: 9, color: AppColors.textGrey)),
                      const SizedBox(height: 14),
                      Obx(() => PhotoPickerBox(
                            label: 'Upload Photo',
                            bytes: controller.pickedBytes.value,
                            photoBase64: controller.currentPhoto,
                            onTap: controller.pickImage,
                          )),
                      const SizedBox(height: 16),
                      CustomTextField(
                        label: 'Title',
                        hint: 'Product Name',
                        controller: controller.nameController,
                        validator: (v) => Validators.required(v, 'Title'),
                      ),
                      const SizedBox(height: 14),
                      Obx(() => CustomDropdown<String>(
                            label: 'Category',
                            hint: 'Select One',
                            value: controller.selectedCategoryId.value,
                            items: controller.categories
                                .map((c) => DropdownMenuItem(
                                    value: c.id, child: Text(c.name)))
                                .toList(),
                            onChanged: (v) =>
                                controller.selectedCategoryId.value = v,
                            validator: (v) =>
                                v == null ? 'Select a category' : null,
                          )),
                      const SizedBox(height: 14),
                      CustomTextField(
                        label: 'Set Price',
                        hint: '00.00',
                        controller: controller.priceController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: MenuValidators.price,
                      ),
                      const SizedBox(height: 14),
                      CustomTextField(
                        label: 'Discount',
                        hint: '00.00',
                        controller: controller.discountController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: MenuValidators.discount,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Obx(() => BottomActionBar(
                  buttonText: controller.isEdit ? 'Update' : 'Add',
                  isLoading: controller.isLoading.value,
                  onPressed: controller.save,
                )),
          ],
        ),
      ),
    );
  }
}