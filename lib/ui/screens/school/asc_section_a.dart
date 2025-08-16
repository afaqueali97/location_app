import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_a_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/general_date_picker_field.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';

import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class ASCSectionA extends StatelessWidget {

  final ASCSectionAController controller;


  const ASCSectionA({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
        ()=> Column(
          mainAxisSize: MainAxisSize.min,
        children: [
        SizedBox(height: 12),
        GeneralTextField(tfManager: controller.visitDateTFM,readOnly: true,),
        GeneralTextField(tfManager: controller.yearTFM, readOnly: true),
        // TFMs for General Information Section
        GeneralDropdown(controller: controller.semisCodeDDC, onItemChanged: controller.onSemisCodeChanged),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child:GeneralTextField(tfManager: controller.latitudeTFM)),
            SizedBox(width: 8),
            Flexible(child:  GeneralTextField(tfManager: controller.longitudeTFM)),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child:GeneralTextField(tfManager: controller.yearOfEstablishmentTFM)),
            SizedBox(width: 8),
            Flexible(child:  GeneralTextField(tfManager: controller.clusterCodeTFM)),
          ],
        ),
        Obx(()=> Visibility(visible:controller.isSchoolNameShow.value, child: GeneralTextField(tfManager: controller.schoolNamePrefixTFM,readOnly: true))),
        GeneralTextField(tfManager: controller.phoneTFM),
        GeneralTextField(tfManager: controller.presentAddressTFM, maxLines: 3),
        Obx(()=> Visibility(visible:controller.districtDDC.selectedItem.value!=null , child: GeneralDropdown(controller: controller.districtDDC, readOnly: true))),
        Obx(()=> Visibility(visible:controller.talukaDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.talukaDDC, readOnly: true))),
        Obx(()=> Visibility(visible:controller.ucDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.ucDDC, readOnly: true))),
        GeneralDropdown(controller: controller.dehDDC, onItemChanged: controller.onDehChanged),
        GeneralDropdown(controller: controller.villageDDC, onItemChanged: controller.onVillageChanged),
        GeneralDropdown(controller: controller.tappaDDC, onItemChanged: controller.onTappaChanged),
        Obx(()=> Visibility(visible:controller.regionDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.regionDDC, readOnly: true))),
        GeneralTextField(tfManager: controller.nationalAssemblyTFM),
        GeneralTextField(tfManager: controller.provincialAssemblyTFM),
        MultiSelectionCheckbox(controller: controller.visibleLocationMSC),
        MultiSelectionCheckbox(controller: controller.locationMSC),
        MultiSelectionCheckbox(controller: controller.schoolLocatedMSC),
        Obx(()=> Visibility(visible:controller.levelMSC.selectedItems.isNotEmpty , child:MultiSelectionCheckbox(controller: controller.levelMSC))),
        MultiSelectionCheckbox(controller: controller.genderMSC),
        MultiSelectionCheckbox(controller: controller.shiftMSC),
        GeneralDropdown(controller: controller.schoolAdministrationDDC),
        CustomSectionHeader(title: 'School Status'),
        GeneralDropdown(controller: controller.schoolStatusDetailDDC),
        if(controller.schoolStatusDetailDDC.selectedItem.value?.title == "Closed")
          Column(
            children: [
              GeneralDropdown(controller: controller.schoolCLoseDurationDDC),
              GeneralDropdown(controller: controller.schoolReasonCloseDDC),
            ],
          ),
          GeneralDropdown(controller: controller.isBranchSchoolDDC, onItemChanged: controller.onBranchSchoolChanged),
        if(controller.isBranchSchoolDDC.selectedItem.value?.title.toString().toLowerCase() == "yes")
          GeneralTextField(tfManager: controller.semisMainGateTFM),
        GeneralDropdown(controller: controller.isCampusSchoolDDC, onItemChanged: controller.onCampusSchoolChanged),
        if(controller.isCampusSchoolDDC.selectedItem.value?.title.toString().toLowerCase() == "yes")
          GeneralTextField(tfManager: controller.noOfMergeSchoolTFM),
        GeneralTextField(tfManager: controller.noOfSEFSchoolTFM),
        GeneralTextField(tfManager: controller.noOfPrivateSchoolTFM),
        MultiSelectionCheckbox(controller: controller.isClusterHubSchoolMSC),
        if(controller.isClusterHubSchoolMSC.isYesSelected)
          Column(
            children: [
              GeneralTextField(tfManager: controller.noOfFeedersTFM),
              GeneralTextField(tfManager: controller.nameOfCHTTFM),
              MultiSelectionCheckbox(controller: controller.isCHTGazzetedOfficerMSC),
            ],
          ),
        MultiSelectionCheckbox(controller: controller.isAdoptedSchoolMSC),
        if(controller.isAdoptedSchoolMSC.isYesSelected)
          Column(
            children: [
              MultiSelectionCheckbox(controller: controller.whoIsSchoolAdopterMSC),
              GeneralTextField(tfManager: controller.nameOfAdopterTFM),
              GeneralTextField(tfManager: controller.numberOfAdopterTFM),
              GeneralDatePickerField(dateManager: controller.dateOfAdopterDTM)
            ],
          ),

      ]),
    );
  }



}