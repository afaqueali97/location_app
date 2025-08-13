/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:flutter/material.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_info_section_controller.dart';
import 'package:rsu_mobile/ui/widgets/general_dropdown.dart';
import 'package:rsu_mobile/ui/widgets/general_text_field.dart';

class WashInfoSection extends StatelessWidget {

  final WashInfoSectionController controller;


  const WashInfoSection({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(children: [

      GeneralTextField(tfManager: controller.timeOfInterviewTFM,readOnly: true,),

      GeneralTextField(tfManager: controller.nameOfRespondentTFM),
      GeneralTextField(tfManager: controller.cnicOfRespondentTFM),
      GeneralTextField(tfManager: controller.contactOfRespondentTFM),
      GeneralDropdown(controller: controller.roleOfRespondentDDC),
      GeneralDropdown(controller: controller.districtDDC, onItemChanged: controller.onDistrictChanged),
      GeneralDropdown(controller: controller.talukaDDC, onItemChanged: controller.onTalukaChanged),
      GeneralDropdown(controller: controller.ucDDC, onItemChanged: controller.onUCChanged),
      GeneralDropdown(controller: controller.dehDDC, onItemChanged: controller.onDehChanged),
      GeneralDropdown(controller: controller.missionDDC),
      GeneralDropdown(controller: controller.villageDDC),



    ]);
  }



}
