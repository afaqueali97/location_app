import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/custom_checkbox_controller.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomCheckbox extends StatelessWidget {
  final CustomCheckboxController controller;

  const CustomCheckbox({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        controller.options.length,
            (index) => Obx(
              () => CheckboxListTile(
            title: Text(controller.options[index].title),
            value: controller.selectedOptions.contains(controller.options[index]),
            onChanged: (value) {
              controller.toggleOption(controller.options[index]);
            },
          ),
        ),
      ),
    );
  }
}
