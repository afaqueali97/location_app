import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_c_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';
import 'package:rsu_mobile/utils/string_utils.dart';

import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class ASCSectionC extends StatelessWidget {

  final AscSectionCController controller;
  const ASCSectionC({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Obx(
        ()=> Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            const Text('25. Basic Facilities', style: TextStyle(fontWeight: FontWeight.bold)),
            GeneralDropdown(controller: controller.electricityAvailableDDC,onItemChanged: (value){
              if(value.title == "No"){
                controller.electricitySourceDDC.selectItemByTitle("No Electricity Connection");
              }else if(value.title == "Yes"){
                controller.electricitySourceDDC.selectedItem.value = null;
              }
            },),
            GeneralDropdown(controller: controller.electricitySourceDDC,onItemChanged: (value){
              if(value.title == "No Electricity Connection"){
                CustomDialogs().showDialog("Warning",
                    "If Electricity Availablity selected as Yes then Source of Electricity connection can't be selected as No Electricity Connection",
                    DialogType.warning);
                controller.electricitySourceDDC.selectedItem.value = null;
              }
            },
              readOnly: controller.electricityAvailableDDC.selectedItem.value != null &&
                  controller.electricityAvailableDDC.selectedItem.value.title == "No",
            ),
            if(controller.electricityAvailableDDC.selectedItem.value != null &&
                controller.electricityAvailableDDC.selectedItem.value.title == "No")
              GeneralDropdown(controller: controller.reasonForNoElectricConnectionDDC),
            if(controller.electricitySourceDDC.selectedItem.value != null &&
                controller.electricitySourceDDC.selectedItem.value.title == "KE/HESCO/SEPCO")
              GeneralDropdown(controller: controller.meterDetailsDDC),
            if(controller.electricitySourceDDC.selectedItem.value != null &&
                controller.electricitySourceDDC.selectedItem.value.title == "Solar System")
              GeneralTextField(tfManager: controller.noOfSolarPlates),
            if(controller.electricityAvailableDDC.selectedItem.value != null &&
                controller.electricityAvailableDDC.selectedItem.value.title == "Yes")
              GeneralDropdown(controller: controller.statusOfElectrificationDDC),

            GeneralDropdown(controller: controller.boundaryWallAvailableDDC),
            if(controller.boundaryWallAvailableDDC.selectedItem.value != null &&
                controller.boundaryWallAvailableDDC.selectedItem.value.title == "Yes")
              GeneralDropdown(controller: controller.heightOfBoundaryWallAvailableDDC),
            if(controller.boundaryWallAvailableDDC.selectedItem.value != null &&
                controller.boundaryWallAvailableDDC.selectedItem.value.title == "Yes")
              GeneralDropdown(controller: controller.conditionOfBoundaryWallDDC),
            GeneralDropdown(controller: controller.waterAvailableDDC),

            if(controller.waterAvailableDDC.selectedItem.value != null &&
                controller.waterAvailableDDC.selectedItem.value!.title == "Yes")
              GeneralDropdown(controller: controller.drinkingWaterProvisionModeDDC),
            if(controller.waterAvailableDDC.selectedItem.value != null &&
                controller.waterAvailableDDC.selectedItem.value!.title == "Yes")
              MultiSelectionCheckbox(controller: controller.drinkingWaterSourceMSC),

            GeneralDropdown(controller: controller.studentToiletFacilityDDC),
            if(controller.studentToiletFacilityDDC.selectedItem.value != null &&
                controller.studentToiletFacilityDDC.selectedItem.value!.title == "Yes")
              Row(
                children: [
                  Expanded(child: GeneralTextField(tfManager: controller.functionalStudentToiletsTFM)),
                  const SizedBox(width: 8),
                  Expanded(child: GeneralTextField(tfManager: controller.nonFunctionalStudentToiletsTFM)),
                ],
              ),

            GeneralDropdown(controller: controller.staffToiletFacilityDDC),

            if(controller.staffToiletFacilityDDC.selectedItem.value != null &&
                controller.staffToiletFacilityDDC.selectedItem.value!.title == "Yes")
            Row(
              children: [
                Expanded(child: GeneralTextField(tfManager: controller.functionalStaffToiletsTFM)),
                const SizedBox(width: 8),
                Expanded(child: GeneralTextField(tfManager: controller.nonFunctionalStaffToiletsTFM)),
              ],
            ),

            if(controller.studentToiletFacilityDDC.selectedItem.value != null &&
                controller.studentToiletFacilityDDC.selectedItem.value!.title == "Yes" &&
                controller.functionalStudentToiletsTFM.controller.text.isNotEmpty &&
                controller.functionalStudentToiletsTFM.controller.text.toInt > 0)
              MultiSelectionCheckbox(controller: controller.functionalToiletConditionMSC),

            if(controller.studentToiletFacilityDDC.selectedItem.value != null &&
                controller.studentToiletFacilityDDC.selectedItem.value!.title == "Yes" &&
                controller.nonFunctionalStudentToiletsTFM.controller.text.isNotEmpty &&
                controller.nonFunctionalStudentToiletsTFM.controller.text.toInt > 0)
              MultiSelectionCheckbox(controller: controller.nonFunctionalToiletReasonsMSC),

            GeneralDropdown(controller: controller.toiletLockSystemAvailableDDC),
            GeneralDropdown(controller: controller.studentsCanLockToiletDDC),

            GeneralDropdown(controller: controller.rampAvailableDDC),
            GeneralDropdown(controller: controller.specialNeedsToiletAvailableDDC),

            GeneralDropdown(controller: controller.handWashFacilityDDC),
            if(controller.handWashFacilityDDC.selectedItem.value != null &&
                controller.handWashFacilityDDC.selectedItem.value!.title == "Yes")
              GeneralDropdown(controller: controller.soapAvailableAtHandWashDDC),

            const SizedBox(height: 12),
            const Text('26a. Which of the lab facility is available in the School?', style: TextStyle(fontWeight: FontWeight.bold)),
            GeneralDropdown(controller: controller.computerLabAvailableDDC),
            if(controller.computerLabAvailableDDC.selectedItem.value !=null && (controller.computerLabAvailableDDC.selectedItem.value.title =="Functional" || controller.computerLabAvailableDDC.selectedItem.value.title =="Non-functional"))
              MultiSelectionCheckbox(controller: controller.computerLabAttendantAvailableMSC),
            GeneralDropdown(controller: controller.chemistryLabAvailableDDC),
            if(controller.chemistryLabAvailableDDC.selectedItem.value !=null && (controller.chemistryLabAvailableDDC.selectedItem.value.title =="Functional" || controller.chemistryLabAvailableDDC.selectedItem.value.title =="Non-functional"))
              MultiSelectionCheckbox(controller: controller.chemistryLabAttendantAvailableMSC),
            GeneralDropdown(controller: controller.biologyLabAvailableDDC),
            if(controller.biologyLabAvailableDDC.selectedItem.value !=null && (controller.biologyLabAvailableDDC.selectedItem.value.title =="Functional" || controller.biologyLabAvailableDDC.selectedItem.value.title =="Non-functional"))
              MultiSelectionCheckbox(controller: controller.biologyLabAttendantAvailableMSC),
            GeneralDropdown(controller: controller.scienceLabAvailableDDC),
            if(controller.scienceLabAvailableDDC.selectedItem.value !=null && (controller.scienceLabAvailableDDC.selectedItem.value.title =="Functional" || controller.scienceLabAvailableDDC.selectedItem.value.title =="Non-functional"))
              MultiSelectionCheckbox(controller: controller.scienceLabAttendantAvailableMSC),
            GeneralDropdown(controller: controller.physicsLabAvailableDDC),
            if(controller.physicsLabAvailableDDC.selectedItem.value !=null && (controller.physicsLabAvailableDDC.selectedItem.value.title =="Functional" || controller.physicsLabAvailableDDC.selectedItem.value.title =="Non-functional"))
              MultiSelectionCheckbox(controller: controller.physicsLabAttendantAvailableMSC),
            GeneralDropdown(controller: controller.homeEconomicsLabAvailableDDC),
            if(controller.homeEconomicsLabAvailableDDC.selectedItem.value !=null && (controller.homeEconomicsLabAvailableDDC.selectedItem.value.title =="Functional" || controller.homeEconomicsLabAvailableDDC.selectedItem.value.title =="Non-functional"))
              MultiSelectionCheckbox(controller: controller.homeEconomicsLabAttendantAvailableMSC),

            const SizedBox(height: 12),
            const Text('ICT Facilities', style: TextStyle(fontWeight: FontWeight.bold)),
            GeneralDropdown(controller: controller.ictFacilityAvailableDDC),
            GeneralDropdown(controller: controller.digitalFacilityForOnlineTeachingDDC),

            const SizedBox(height: 12),
            const Text('29. Which of the following facilities are available in the School?', style: TextStyle(fontWeight: FontWeight.bold)),
            GeneralDropdown(controller: controller.medicalFirstAidBoxDDC),
            if(controller.medicalFirstAidBoxDDC.selectedItem.value != null &&
                (controller.medicalFirstAidBoxDDC.selectedItem.value!.title == "Functional" ||
                    controller.medicalFirstAidBoxDDC.selectedItem.value!.title == "Non-functional"))
              MultiSelectionCheckbox(controller: controller.firstAidItemsAvailableMSC),

            GeneralDropdown(controller: controller.playGroundDDC),
            if(            controller.playGroundDDC.selectedItem.value != null &&
                (controller.playGroundDDC.selectedItem.value!.title == "Functional" ||
                    controller.playGroundDDC.selectedItem.value!.title == "Non-functional"))
              GeneralTextField(tfManager: controller.playGroundAreaTFM),

            GeneralDropdown(controller: controller.libraryDDC),
            if(controller.libraryDDC.selectedItem.value != null &&
                (controller.libraryDDC.selectedItem.value!.title == "Functional" ||
                    controller.libraryDDC.selectedItem.value!.title == "Non-functional"))
              GeneralTextField(tfManager: controller.libraryBooksCountTFM),

            GeneralDropdown(controller: controller.sportsEquipmentDDC),
            if(controller.sportsEquipmentDDC.selectedItem.value != null &&
                controller.sportsEquipmentDDC.selectedItem.value!.title == "Available")
              MultiSelectionCheckbox(controller: controller.sportsEquipmentAvailableMSC),

            GeneralDropdown(controller: controller.treePlantationDDC),
            if(controller.treePlantationDDC.selectedItem.value != null &&
                (controller.treePlantationDDC.selectedItem.value!.title == "Functional" ||
                    controller.treePlantationDDC.selectedItem.value!.title == "Non-functional"))
              GeneralTextField(tfManager: controller.treePlantationCountTFM),

            GeneralDropdown(controller: controller.internetConnectionDDC),
            if(controller.internetConnectionDDC.selectedItem.value != null &&
                (controller.internetConnectionDDC.selectedItem.value!.title == "Functional" ||
                    controller.internetConnectionDDC.selectedItem.value!.title == "Non-functional"))
              MultiSelectionCheckbox(controller: controller.internetConnectionTypeMSC),

            MultiSelectionCheckbox(controller: controller.mobileServiceAvailableMSC,onChange: (value){
              if(value.title!="No Service"){
                controller.mobileServiceAvailableMSC.selectedItems.removeWhere((element) => element.title=="No Service");
              }else if(value.title=="No Service"){
                controller.mobileServiceAvailableMSC.clear();
                controller.mobileServiceAvailableMSC.selectItemsFromTitles(value.title);}},),

            if((controller.mobileServiceAvailableMSC.selectedItems != [] && controller.mobileServiceAvailableMSC.selectedItems.any((model)=>model.title!="No Service")))
              MultiSelectionCheckbox(controller: controller.internetSignalCoverageMSC),

            GeneralDropdown(controller: controller.hostelDDC),
            if (controller.hostelDDC.selectedItem.value != null &&
                (controller.hostelDDC.selectedItem.value!.title == "Functional" ||
                    controller.hostelDDC.selectedItem.value!.title == "Non-functional"))
              GeneralTextField(tfManager: controller.noOfHostelRoomsTFM),

            GeneralDropdown(controller: controller.canteenDDC),
            if (controller.canteenDDC.selectedItem.value != null &&
                (controller.canteenDDC.selectedItem.value!.title == "Functional" ||
                    controller.canteenDDC.selectedItem.value!.title == "Non-functional"))

             GeneralDropdown(
            controller: controller.canteenAdministratedByDDC,
            ),
            GeneralDropdown(controller: controller.auditoriumDDC),
            if (controller.auditoriumDDC.selectedItem.value != null &&
                (controller.auditoriumDDC.selectedItem.value!.title == "Functional" ||
                    controller.auditoriumDDC.selectedItem.value!.title == "Non-functional"))
              GeneralDropdown(controller: controller.auditoriumScreenSoundSystemDDC,),

            const SizedBox(height: 12),
            const Text('30. Write Total No. of following facilities available in School', style: TextStyle(fontWeight: FontWeight.bold)),
            ..._buildFacilityCountFields(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFacilityCountFields() {
    List<Widget> fields = [];

    // Get all facility names
    final facilityNames = controller.facilityCountWorkingTFMs.keys.toList();

    for (var facility in facilityNames) {
      fields.add(
        Obx(
            ()=> Column(
            children: [
              Text(facility.replaceAll('_', ' ').toTitleCase()), // Display facility name as title
              Row(
                children: [
                  Expanded(
                    child: GeneralTextField(
                      tfManager: controller.facilityCountWorkingTFMs[facility]!.value,
                      onChange: (value) {
                        controller.facilityCountWorkingTFMs[facility]!.refresh();
                        controller.facilityCountTotalTFMs[facility]!.value.controller.text = "${controller.facilityCountWorkingTFMs[facility]!.value.controller.text.toInt + controller.facilityCountRepairableTFMs[facility]!.value.controller.text.toInt}";
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GeneralTextField(
                      tfManager: controller
                          .facilityCountRepairableTFMs[facility]!.value,
                        onChange: (value) {
                          controller.facilityCountRepairableTFMs[facility]!.refresh();
                          controller.facilityCountTotalTFMs[facility]!.value.controller.text = "${controller.facilityCountWorkingTFMs[facility]!.value.controller.text.toInt + controller.facilityCountRepairableTFMs[facility]!.value.controller.text.toInt}";
                        }
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GeneralTextField(
                      tfManager: controller
                          .facilityCountTotalTFMs[facility]!.value,readOnly: true,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    );
  }

    return fields;
  }

}