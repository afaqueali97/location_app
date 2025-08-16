import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';

import '../../../controllers/screens/school/asc_section_b_controller.dart';
import '../../widgets/custom_section_header.dart';
import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class AscSectionB extends StatelessWidget {
  final AscSectionBController controller;

  const AscSectionB({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          SizedBox(height: 12),
          CustomSectionHeader(title: 'School Building Detail'),
          GeneralDropdown(controller: controller.buildingAvailabilityDDC),
          if (controller.buildingAvailabilityDDC.selectedItem.value?.id == "1")
            Column(
              children: [
                GeneralDropdown(controller: controller.buildingOwnershipDDC),
                if (controller.buildingOwnershipDDC.selectedItem.value?.id == "2")
                  GeneralTextField(tfManager: controller.sharedBuildingSemisTFM),
                MultiSelectionCheckbox(controller: controller.typeOfBuildingMSC),
                MultiSelectionCheckbox(controller: controller.buildingConditionMSC),
                MultiSelectionCheckbox(controller: controller.isSchoolMainGateMSC),
                GeneralDropdown(controller: controller.isSchoolSecurityTypeDDC),
                if (controller.isSchoolSecurityTypeDDC.selectedItem.value?.id == "1")
                  MultiSelectionCheckbox(controller: controller.ifHasSecurityMSC),
                MultiSelectionCheckbox(controller: controller.hasRoomFacilitiesMSC),
                GeneralTextField(tfManager: controller.schoolAreaTFM),
                GeneralTextField(tfManager: controller.noOfRoomsTFM, onChange: (v) => controller.isRoomAdded(v.isNotEmpty)),
                if (controller.isRoomAdded.value)
                  Column(
                    children: [
                      CustomSectionHeader(title: 'Total number of rooms used as classrooms'),
                      GeneralTextField(
                        tfManager: controller.primaryTFM,
                        onChange: (v) {
                          int primary = int.tryParse(v) ?? 0;
                          int postPrimary = int.tryParse(controller.postPrimaryTFM.controller.text) ?? 0;
                          controller.totalsRoomsTFM.controller.text = (primary + postPrimary).toString();
                        },
                      ),
                      GeneralTextField(
                        tfManager: controller.postPrimaryTFM,
                        onChange: (v) {
                          int primary = int.tryParse(controller.primaryTFM.controller.text) ?? 0;
                          int postPrimary = int.tryParse(v) ?? 0;
                          controller.totalsRoomsTFM.controller.text = (primary + postPrimary).toString();
                        },
                      ),
                      GeneralTextField(tfManager: controller.totalsRoomsTFM, readOnly: true),
                    ],
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
