import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/menu_validators.dart';
import '../../../core/utils/validators.dart';
import '../../../widgets/bottom_action_bar.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/photo_picker_box.dart';
import '../../../widgets/screen_header.dart';
import 'deal_form_controller.dart';

class DealFormScreen extends GetView<DealFormController> {
  const DealFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: ScreenHeader(title: 'Create a Deal'),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        label: 'Title',
                        hint: 'Special Deal',
                        controller: controller.titleController,
                        validator: (v) => Validators.required(v, 'Title'),
                      ),
                      const SizedBox(height: 14),
                      Obx(() => PhotoPickerBox(
                            bytes: controller.pickedBytes.value,
                            onTap: controller.pickImage,
                          )),
                      const SizedBox(height: 14),
                      _selectItemsField(),
                      const SizedBox(height: 14),
                      CustomTextField(
                        label: 'Item Price',
                        hint: '500',
                        controller: controller.priceController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        validator: MenuValidators.price,
                      ),
                      const SizedBox(height: 14),
                      CustomTextField(
                        label: 'Discount (%)',
                        hint: '10',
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
                  buttonText: 'Create',
                  isLoading: controller.isLoading.value,
                  onPressed: controller.save,
                )),
          ],
        ),
      ),
    );
  }

  Widget _selectItemsField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Items',
            style:
                GoogleFonts.poppins(fontSize: 12, color: AppColors.textGrey)),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: controller.openPicker,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Obx(() {
                    final text = controller.selectedText;
                    return Text(
                      text.isEmpty ? 'Select One' : text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: text.isEmpty
                              ? AppColors.textGrey
                              : AppColors.textDark),
                    );
                  }),
                ),
                const Icon(Icons.keyboard_arrow_down,
                    color: AppColors.textGrey),
              ],
            ),
          ),
        ),
      ],
    );
  }
}