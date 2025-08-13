/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_water_section_controller.dart';
import 'package:rsu_mobile/ui/widgets/general_text_field.dart';

import '../../widgets/general_dropdown.dart';
import '../../widgets/multi_selection_checkbox.dart';

class WashWaterSection extends StatelessWidget {
  final WashWaterSectionController controller;

  const WashWaterSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GeneralTextField(tfManager: controller.surveyNumberTFM),
      GeneralDropdown(controller: controller.typeOfWaterSourceDDC),
      GeneralDropdown(controller: controller.useDDC),
      MultiSelectionCheckbox(controller: controller.useForIrrigationMSC),
      GeneralDropdown(controller: controller.waterStatusDDC),
      Obx(() => Visibility(
            visible: controller.waterStatusDDC.selectedItem.value != null && (controller.waterStatusDDC.selectedItem.value.id == '1' || controller.waterStatusDDC.selectedItem.value.id == '2'),
            child: Column(
              children: [
                GeneralTextField(tfManager: controller.waterUsedPerHourTFM),
              ],)),
      ),
      Obx(() => Visibility(
            visible: controller.waterStatusDDC.selectedItem.value != null && controller.waterStatusDDC.selectedItem.value.id == '3',
            child: Column(
              children: [
                GeneralTextField(tfManager: controller.nonFunctionalTFM),
              ],
            )),
      ),
      GeneralDropdown(controller: controller.reliabilityOfWaterSourceDDC),
      GeneralTextField(tfManager: controller.numberOfHHsServedByTheWaterSourceTFM),
      GeneralDropdown(controller: controller.ownershipDDC),
      GeneralTextField(tfManager: controller.yearOfInstallationTFM),
      GeneralTextField(tfManager: controller.accessibilityTFM),
      GeneralDropdown(controller: controller.waterQualityMonitoringDDC),
      GeneralDropdown(controller: controller.waterQualityDDC),
      GeneralDropdown(controller: controller.operationAndMaintenanceDDC),
      Obx(() => Visibility(
            visible: controller.operationAndMaintenanceDDC.selectedItem.value != null && controller.operationAndMaintenanceDDC.selectedItem.value.id == '1',
            child: Column(children: [
              GeneralTextField(tfManager: controller.numberOfPeopleTFM),
              GeneralTextField(tfManager: controller.rolesOfPeopleTFM),
              GeneralTextField(tfManager: controller.totalYearlyExpenditureTFM),
            ])),
      ),
      GeneralTextField(tfManager: controller.maintenanceFrequencyTFM),
      MultiSelectionCheckbox(controller: controller.waterFeesMSC),
      Obx(() => Visibility(
            visible: controller.waterFeesMSC.selectedItems.isNotEmpty && controller.waterFeesMSC.selectedItems.first.id == "1",
            child: Column(
              children: [
                GeneralTextField(tfManager: controller.waterAmountTFM),
                GeneralTextField(tfManager: controller.waterPercentageTFM),
              ],
            )),
      ),
      GeneralDropdown(controller: controller.affectedPastFloodsDDC),
      MultiSelectionCheckbox(controller: controller.otherSourceOfWaterMSC),
      Obx(
        () => Visibility(
            visible: controller.otherSourceOfWaterMSC.selectedItems.isNotEmpty && controller.otherSourceOfWaterMSC.selectedItems.first.id == "1",
            child: Column(
              children: [
                GeneralTextField(tfManager: controller.otherSourceSpecifyTFM),
                GeneralTextField(tfManager: controller.otherSourceFunctionalityTFM),
                GeneralTextField(tfManager: controller.otherSourcePeopleTFM),
              ],
            )),
      ),
      MultiSelectionCheckbox(controller: controller.pitsOfWaterMSC),
      MultiSelectionCheckbox(controller: controller.waterborneDiseaseMSC),
      GeneralTextField(tfManager: controller.disposalOfLatrineTFM),
      MultiSelectionCheckbox(controller: controller.septicTanksMSC),
    ]);
  }
}
