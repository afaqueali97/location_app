/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_sanitation_section_controller.dart';
import 'package:rsu_mobile/ui/widgets/general_dropdown.dart';
import 'package:rsu_mobile/ui/widgets/general_text_field.dart';

import '../../widgets/multi_selection_checkbox.dart';

class WashSanitationSection extends StatelessWidget {
  final WashSanitationSectionController controller;

  const WashSanitationSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GeneralTextField(tfManager: controller.surveyNumberTFM),
      GeneralDropdown(controller: controller.typeOfToiletFacilityDDC),
      GeneralDropdown(controller: controller.waterStatusDDC),
      Obx(
        () => Visibility(
            visible: controller.waterStatusDDC.selectedItem.value != null &&
                controller.waterStatusDDC.selectedItem.value.id == '3',
            child: Column(
              children: [
                GeneralTextField(tfManager: controller.nonFunctionalTFM),
              ],
            )),
      ),
      GeneralTextField(
          tfManager: controller.numberOfHHsServedByTheToiletFacilityTFM),
      GeneralDropdown(controller: controller.ownershipDDC),
      GeneralTextField(tfManager: controller.yearOfConstructionTFM),
      GeneralTextField(tfManager: controller.accessibilityTFM),
      MultiSelectionCheckbox(
          controller: controller.culturalAndGenderAppropriatenessMSC),
      GeneralDropdown(
          controller: controller.hasPitLatrinesOrSepticTanksBeenEmptiedDDC),
      Obx(
        () => Visibility(
          visible: controller.hasPitLatrinesOrSepticTanksBeenEmptiedDDC
                      .selectedItem.value !=
                  null &&
              (controller.hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem
                          .value.id ==
                      '1' ||
                  controller.hasPitLatrinesOrSepticTanksBeenEmptiedDDC
                          .selectedItem.value.id ==
                      '2'),
          child: GeneralDropdown(
              controller: controller.pitOrSepticEmptyingInfoDDC),
        ),
      ),
      Obx(
        () => Visibility(
            visible: controller.pitOrSepticEmptyingInfoDDC.selectedItem.value !=
                    null &&
                controller.pitOrSepticEmptyingInfoDDC.selectedItem.value.id ==
                    '1',
            child: Column(
              children: [
                MultiSelectionCheckbox(
                    controller: controller.emptiedToTreatmentPlantMSC),
                MultiSelectionCheckbox(
                    controller: controller.buriedInCoveredPitMSC),
              ],
            )),
      ),
      Obx(
        () => Visibility(
            visible: controller.pitOrSepticEmptyingInfoDDC.selectedItem.value !=
                    null &&
                controller.pitOrSepticEmptyingInfoDDC.selectedItem.value.id ==
                    '2',
            child: Column(
              children: [
                MultiSelectionCheckbox(
                    controller: controller.buriedInCoveredPitByHHMSC),
                MultiSelectionCheckbox(
                    controller: controller.disposedInOpenOrUncoveredAreaMSC),
              ],
            )),
      ),
      // Obx(
      //   () => Visibility(
      //       visible: controller.pitOrSepticEmptyingInfoDDC.selectedItem.value !=
      //               null &&
      //           controller.pitOrSepticEmptyingInfoDDC.selectedItem.value.id ==
      //               '3',
      //       child: GeneralTextField(tfManager: controller.otherTFM)),
      // ),
      GeneralDropdown(
          controller: controller.toiletFacilityWasAffectedByTheFloodsDDC),
      MultiSelectionCheckbox(
          controller: controller.functionalHandWashingAccessMSC),
      MultiSelectionCheckbox(controller: controller.soapAvailableMSC),
    ]);
  }
}
