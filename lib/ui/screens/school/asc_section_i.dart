import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_browse_image_widget.dart';
import 'package:rsu_mobile/ui/widgets/general_date_picker_field.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';
import '../../../controllers/screens/school/asc_section_i_controller.dart';
import '../../widgets/custom_section_header.dart';
import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class AscSectionI extends StatelessWidget {
  final AscSectionIController controller;

  const AscSectionI({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 12),
        GeneralTextField(tfManager: controller.nameTFM),
        GeneralTextField(tfManager: controller.cnicTFM),
        GeneralTextField(tfManager: controller.phoneTFM),
        GeneralTextField(tfManager: controller.emailTFM),
        MultiSelectionCheckbox(controller: controller.genderMSC),
        MultiSelectionCheckbox(controller: controller.designationMSC),
        GeneralDatePickerField(dateManager: controller.dateDTM),
        MultiSelectionCheckbox(controller: controller.addDataEnumeratorMSC),
        Obx(
            ()=> controller.addDataEnumeratorMSC.selectedItem.id == "0"?
            Column(
              children: [
                GeneralTextField(tfManager: controller.dataEnumNameTFM),
                GeneralTextField(tfManager: controller.dataEnumCNICTFM),
                GeneralTextField(tfManager: controller.dataEnumPhoneTFM),
              ],
            ):controller.addDataEnumeratorMSC.selectedItem.id == "1"?
          Column(
            children: [
              GeneralDropdown(controller: controller.dataEnumeratorDDC, onItemChanged: controller.onDataEnumeratorSelected),
              Visibility(
                  visible: controller.dataEnumerator.value.id.isNotEmpty,
                  child: Column(
                    children: [
                      GeneralTextField(tfManager: controller.dataEnumNameTFM , readOnly: true),
                      GeneralTextField(tfManager: controller.dataEnumCNICTFM , readOnly: true),
                      GeneralTextField(tfManager: controller.dataEnumPhoneTFM , readOnly: true),
                    ],
                  ),
                ),
            ],
          ):SizedBox(),
        ),
        CustomBrowseImageWidget(controller: controller.ascImagesIMC,withBrows: true),
        CustomSectionHeader(title: 'General Remarks'),
        GeneralTextField(tfManager: controller.remarksTFM, maxLines: 4),
        SizedBox(height: 12),
      ],
    );
  }
}
