import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/general_dropdown.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import '../../../controllers/screens/school/asc_section_g_controller.dart';
import '../../widgets/general_text_field.dart';
import '../../widgets/multi_selection_checkbox.dart';

class AscSectionG extends StatelessWidget {
  final AscSectionGController controller;
  const AscSectionG({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSectionHeader(title: "Attacks on School and corporal Punishment"),
        MultiSelectionCheckbox(controller: controller.schoolAttackedDuringYearMSC,),
        Obx(() =>  Visibility(
            visible: controller.schoolAttackedDuringYearMSC.allSelectedItemTitles.isYes,
            child: Column(
            children: [
              GeneralTextField(tfManager: controller.noOfAttacksTFM,),
              GeneralDropdown(controller: controller.victimOfAttackDDC,),
            ],
          )),
        ),
        MultiSelectionCheckbox(controller: controller.incidentRegisteredWithPoliceMSC),
        MultiSelectionCheckbox(controller: controller.anyIncidenceOfCorporalPunishmentMSC),
        Obx(() => Visibility(visible:controller.anyIncidenceOfCorporalPunishmentMSC.allSelectedItemTitles.isYes,child: GeneralTextField(tfManager: controller.noOfComplaintsTFM,))),
        MultiSelectionCheckbox(controller: controller.corporalPunishmentReportedMSC,),

      ],
    );
  }
}
