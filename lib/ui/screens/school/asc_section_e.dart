import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_e_controller.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/custom_table.dart';
import 'package:rsu_mobile/ui/widgets/grades_table.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';
import '../../widgets/general_text_field.dart';

class AscSectionE extends StatelessWidget {
  final AscSectionEController controller;
  const AscSectionE({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        CustomSectionHeader(title: "Minority, Refugees & Disability Enrollment"),
        MultiSelectionCheckbox(controller: controller.isMinorityStudentsEnrolledMSC),
        Obx(()=> Visibility(
          visible: controller.isMinorityStudentsEnrolledMSC.selectedItems.isNotEmpty && controller.isMinorityStudentsEnrolledMSC.isYesSelected,
          child: CustomTable(
            titleWidth: 65,
            cellWidth: 60,
            title: 'Religion',
            tableName: 'Gender',
            headings: {
              'Hindu':'hindu',
              'Christian':'christian',
              'Sikh':'sikh',
              'Other':'other',
              'Total':'total',
            },
            data: {
              'Boys' : controller.sectionEModel.minorityBoysEnrolled,
              'Girls' : controller.sectionEModel.minorityGirlsEnrolled,
            },
          ),
        )),

        MultiSelectionCheckbox(controller: controller.hasStudentsWithRefugeeMSC),
        Obx(()=> Visibility(
          visible: controller.hasStudentsWithRefugeeMSC.selectedItems.isNotEmpty && controller.hasStudentsWithRefugeeMSC.isYesSelected,
          child: GradesTable(

            titleWidth: 70,
            title: 'Refugee Students Enrollment',
            tableName: 'Class',
            data: {
              "No. of Student": controller.sectionEModel.studentsWithRefugee,
            },
          ),
        )),

        MultiSelectionCheckbox(controller: controller.hasStudentWithSeeingDifficultyMSC),
        Obx(()=> Visibility(
          visible: controller.hasStudentWithSeeingDifficultyMSC.selectedItems.isNotEmpty && controller.hasStudentWithSeeingDifficultyMSC.isYesSelected,
          child: GradesTable(
            titleWidth: 70,
            title: 'Seeing Difficulty Students Enrollment',
            tableName: 'Class',
            data: {
              "Some Difficulty": controller.sectionEModel.studentsWithSeeingDifficultySome,
              "Lot of Difficulty": controller.sectionEModel.studentsWithSeeingDifficultyLot,
              "Can not do at all": controller.sectionEModel.studentsWithSeeingDifficultyAll,
            },
          ),
        )),



        MultiSelectionCheckbox(controller: controller.hasStudentsWithHearingDifficultyMSC),
        Obx(()=> Visibility(
          visible: controller.hasStudentsWithHearingDifficultyMSC.selectedItems.isNotEmpty && controller.hasStudentsWithHearingDifficultyMSC.isYesSelected,
          child: GradesTable(
            titleWidth: 70,
            title: 'Hearing Difficulty Students Enrollment',
            tableName: 'Class',
            data: {
              "Some Difficulty": controller.sectionEModel.studentsWithHearingDifficultySome,
              "Lot of Difficulty": controller.sectionEModel.studentsWithHearingDifficultyLot,
              "Can not do at all": controller.sectionEModel.studentsWithHearingDifficultyAll,
            },
          ),
        )),

        MultiSelectionCheckbox(controller: controller.hasStudentsWithWalkingDifficultyMSC),
        Obx(()=> Visibility(
          visible: controller.hasStudentsWithWalkingDifficultyMSC.selectedItems.isNotEmpty && controller.hasStudentsWithWalkingDifficultyMSC.isYesSelected,
          child: GradesTable(
            titleWidth: 70,
            title: 'Walking and Climbing Difficulty Students Enrollment',
            tableName: 'Class',
            data: {
              "Some Difficulty": controller.sectionEModel.studentsWithWalkingDifficultySome,
              "Lot of Difficulty": controller.sectionEModel.studentsWithWalkingDifficultyLot,
              "Can not do at all": controller.sectionEModel.studentsWithWalkingDifficultyAll,
            },
          ),
        )),

        MultiSelectionCheckbox(controller: controller.hasStudentsWithRememberingDifficultyMSC),
        Obx(()=> Visibility(
          visible: controller.hasStudentsWithRememberingDifficultyMSC.selectedItems.isNotEmpty && controller.hasStudentsWithRememberingDifficultyMSC.isYesSelected,
          child: GradesTable(
            titleWidth: 70,
            title: 'Remembering or Concentrating Difficulty Students Enrollment',
            tableName: 'Class',
            data: {
              "Some Difficulty": controller.sectionEModel.studentsWithRememberingDifficultySome,
              "Lot of Difficulty": controller.sectionEModel.studentsWithRememberingDifficultyLot,
              "Can not do at all": controller.sectionEModel.studentsWithRememberingDifficultyAll,
            },
          ),
        )),


        MultiSelectionCheckbox(controller: controller.hasTeachersTrainedForSpecialChildrenMSC),
        MultiSelectionCheckbox(controller: controller.receivedSpecialChildrenLearningMaterialMSC),

        Obx(()=> Visibility(visible: controller.receivedSpecialChildrenLearningMaterialMSC.selectedItems.isNotEmpty && controller.receivedSpecialChildrenLearningMaterialMSC.isYesSelected,
          child: GeneralTextField(tfManager: controller.specialChildrenLearningMaterialSpecifyTFM),
        )),


        GradesTable(
          titleWidth: 70,
          title: 'Age wise Class Enrollment',
          tableName: 'Age',
          data: {
            "3+": controller.sectionEModel.studentsWithAgeThree,
            "4+": controller.sectionEModel.studentsWithAgeFour,
            "5+": controller.sectionEModel.studentsWithAgeFive,
            "6+": controller.sectionEModel.studentsWithAgeSix,
            "7+": controller.sectionEModel.studentsWithAgeSeven,
            "8+": controller.sectionEModel.studentsWithAgeEight,
            "9+": controller.sectionEModel.studentsWithAgeNine,
            "10+": controller.sectionEModel.studentsWithAgeTen,
            "11+": controller.sectionEModel.studentsWithAgeEleven,
            "12+": controller.sectionEModel.studentsWithAgeTwelve,
            "13+": controller.sectionEModel.studentsWithAgeThirteen,
            "14+": controller.sectionEModel.studentsWithAgeFourteen,
            "15+": controller.sectionEModel.studentsWithAgeFifteen,
            "16+": controller.sectionEModel.studentsWithAgeSixteen,
          },
        )

      ],
    );
  }

}
