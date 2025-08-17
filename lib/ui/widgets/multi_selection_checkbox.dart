import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/utils/colors.dart';

import 'general_text_field.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class MultiSelectionCheckbox extends StatelessWidget {
  final MultiSelectionCheckboxController controller;
  final double paddingHorizontal;
  final double paddingVertical;
  final bool readOnly;
  final void Function(ItemModel)? onChange;

  const MultiSelectionCheckbox({super.key,
    this.paddingHorizontal=4,
    this.readOnly=false,
    this.paddingVertical = 4,
    required this.controller,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: paddingVertical, horizontal: paddingHorizontal),
      alignment: Alignment.topLeft,
      child: Obx(()=> Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if((controller.selectedItems.isNotEmpty || !readOnly) && controller.title.isNotEmpty)
            RichText(text: TextSpan(text: controller.title,
              style: const TextStyle(color: kTextColor),
              children: controller.mandatory ? [
                const TextSpan(text: '*', style: TextStyle(color: kRequiredRedColor, fontWeight: FontWeight.bold))
              ] : null,
            )),
          Wrap(children: [
            for (var item in (readOnly ? controller.selectedItems : controller.items))
              _buildChip(item)
          ]),
          Obx(()=> Text(controller.errorMessage.value, style: const TextStyle(color: kRequiredRedColor, fontSize: 12))),
          if (controller.isOtherSpecifySelected)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: GeneralTextField(
                tfManager: controller.otherTFController,
                readOnly: readOnly,
              ),
            ),
        ],
      ),
      ),
    );
  }


  Widget _buildChip(ItemModel item){
    bool isSelected = controller.selectedItems.contains(item);
    return Padding(
      padding: const EdgeInsets.only(right: 2),
      child: GestureDetector(
        onTap: () {
          if(!readOnly) {
            if (!isSelected) {
              if(controller.maxSelection==1) {
                controller.selectedItems.value = [item];
                // if(onChange != null)onChange!(item);
              } else if(controller.selectedItems.length<controller.maxSelection){
                controller.selectedItems.add((item));
              }
            } else if(controller.maxSelection!=1){
              controller.selectedItems.remove(item);
            }
            if (onChange != null) {onChange!(item);}
            controller.validate();
          }
        },
        child: Chip(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: kWhiteColor)
          ),
          avatar: isSelected
              ? const Icon(Icons.check_circle,color: kWhiteColor)
              : const Icon(Icons.circle_outlined,color: kGreyColor),
          backgroundColor: isSelected ? kPrimaryColor : kCardColor,
          label: Text(item.title,
            style: TextStyle(color: isSelected ? kWhiteColor : kTextColor, fontSize: 12),
          ),
        ),
      ),
    );

  }


}
