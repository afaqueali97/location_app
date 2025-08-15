import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/general_info_section_controller.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';

import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class GeneralInfoSection extends StatelessWidget {

  final GeneralInfoSectionController controller;


  const GeneralInfoSection({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisSize: MainAxisSize.min,
      children: [
      SizedBox(height: 12),
      GeneralTextField(tfManager: controller.visitDateTFM,readOnly: true,),
      GeneralTextField(tfManager: controller.yearTFM, readOnly: true),
      // TFMs for General Information Section
      GeneralDropdown(controller: controller.semisCodeDDC, onItemChanged: controller.onSemisCodeChanged),
      GeneralTextField(tfManager: controller.coordinatesTFM),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child:GeneralTextField(tfManager: controller.yearOfEstablishmentTFM)),
          SizedBox(width: 8),
          Flexible(child:  GeneralTextField(tfManager: controller.clusterCodeTFM)),
        ],
      ),
      GeneralTextField(tfManager: controller.schoolNamePrefixTFM),
      GeneralTextField(tfManager: controller.phoneTFM),
      GeneralTextField(tfManager: controller.presentAddressTFM, maxLines: 3),

      // Dropdowns for General Information Section
      Obx(()=> Visibility(visible:controller.districtDDC.selectedItem.value!=null , child: GeneralDropdown(controller: controller.districtDDC, readOnly: true))),
      Obx(()=> Visibility(visible:controller.talukaDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.talukaDDC, readOnly: true))),
      Obx(()=> Visibility(visible:controller.ucDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.ucDDC, readOnly: true))),
      GeneralDropdown(controller: controller.dehDDC, onItemChanged: controller.onDehChanged),
      GeneralDropdown(controller: controller.villageDDC, onItemChanged: controller.onVillageChanged),
      GeneralDropdown(controller: controller.tappaDDC, onItemChanged: controller.onTappaChanged),
      Obx(()=> Visibility(visible:controller.regionDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.regionDDC, readOnly: true))),
      GeneralDropdown(controller: controller.schoolAdministrationDDC),
      
      //MSC 
      GeneralTextField(tfManager: controller.nationalAssemblyTFM),
      GeneralTextField(tfManager: controller.provincialAssemblyTFM),
      MultiSelectionCheckbox(controller: controller.visibleLocationMSC),
      MultiSelectionCheckbox(controller: controller.locationMSC),
      MultiSelectionCheckbox(controller: controller.schoolLocatedMSC),
      Obx(()=> Visibility(visible:controller.levelMSC.selectedItems.isNotEmpty , child:MultiSelectionCheckbox(controller: controller.levelMSC))),
      MultiSelectionCheckbox(controller: controller.genderMSC),
      MultiSelectionCheckbox(controller: controller.shiftMSC),
      MultiSelectionCheckbox(controller: controller.schoolStatusDetailMSC),
      MultiSelectionCheckbox(controller: controller.isBranchSchoolMSC),
      MultiSelectionCheckbox(controller: controller.isCampusSchoolMSC),
      MultiSelectionCheckbox(controller: controller.isClusterHubSchoolMSC),
      GeneralTextField(tfManager: controller.noOfSEFSchoolTFM),
      GeneralTextField(tfManager: controller.noOfPrivateSchoolTFM),
      MultiSelectionCheckbox(controller: controller.isAdoptedSchoolMSC),

    ]);
  }



}