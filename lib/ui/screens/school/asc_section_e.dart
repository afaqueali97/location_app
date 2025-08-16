import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_e_controller.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/custom_table.dart';
import 'package:rsu_mobile/ui/widgets/grades_table.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';
import 'package:rsu_mobile/utils/colors.dart';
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



  // Widget _buildEnrollmentTable() {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     child: Obx(() =>
  //         Container(
  //           decoration: BoxDecoration(
  //             border: Border.all(color: kBlackColor, width: 2),
  //             borderRadius: BorderRadius.circular(5),
  //           ),
  //           child: Column(
  //             children: [
  //               Visibility(visible: controller.selectedRow.value.isEmpty, child: Container()),
  //               _buildEnrollmentHeading(),
  //               _buildEnrollmentRow('ECE', 'ece'),
  //               _buildEnrollmentRow('Kachi', 'kachi'),
  //               _buildEnrollmentRow('Class-I', 'classOne'),
  //               _buildEnrollmentRow('Class-II', 'classTwo'),
  //               _buildEnrollmentRow('Class-III', 'classThree'),
  //               _buildEnrollmentRow('Class-IV', 'classFour'),
  //               _buildEnrollmentRow('Class-V', 'classFive'),
  //               _buildEnrollmentRow('Class-VI', 'classSix'),
  //               _buildEnrollmentRow('Class-VII', 'classSeven'),
  //               _buildEnrollmentRow('Class-VIII', 'classEight'),
  //               _buildEnrollmentRow('Class-IX Arts-General', 'classNineArtsGeneral'),
  //               _buildEnrollmentRow('Class-IX Computer', 'classNineComputer'),
  //               _buildEnrollmentRow('Class-IX Biology', 'classNineBiology'),
  //               _buildEnrollmentRow('Class-IX Commerce', 'classNineCommerce'),
  //               _buildEnrollmentRow('Class-IX Others', 'classNineOthers'),
  //               _buildEnrollmentRow('Class-X Arts-General', 'classTenArtsGeneral'),
  //               _buildEnrollmentRow('Class-X Computer', 'classTenComputer'),
  //               _buildEnrollmentRow('Class-X Biology', 'classTenBiology'),
  //               _buildEnrollmentRow('Class-X Commerce', 'classTenCommerce'),
  //               _buildEnrollmentRow('Class-X Others', 'classTenOthers'),
  //               _buildEnrollmentRow('Class-XI Arts-General', 'classElevenArtsGeneral'),
  //               _buildEnrollmentRow('Class-XI Computer', 'classElevenComputer'),
  //               _buildEnrollmentRow('Class-XI Pre-Medical', 'classElevenPreMedical'),
  //               _buildEnrollmentRow('Class-XI Pre-Engineering', 'classElevenPreEngineering'),
  //               _buildEnrollmentRow('Class-XI Commerce', 'classElevenCommerce'),
  //               _buildEnrollmentRow('Class-XI Others', 'classElevenOthers'),
  //               _buildEnrollmentRow('Class-XII Arts-General', 'classTwelveArtsGeneral'),
  //               _buildEnrollmentRow('Class-XII Computer', 'classTwelveComputer'),
  //               _buildEnrollmentRow('Class-XII Pre-Medical', 'classTwelvePreMedical'),
  //               _buildEnrollmentRow('Class-XII Pre-Engineering', 'classTwelvePreEngineering'),
  //               _buildEnrollmentRow('Class-XII Commerce', 'classTwelveCommerce'),
  //               _buildEnrollmentRow('Class-XII Others', 'classTwelveOthers'),
  //               _buildEnrollmentRow('Total', 'total'),
  //             ],
  //           ),
  //         ),
  //     ),
  //   );
  // }


  // IntrinsicHeight _buildEnrollmentRow(String title, String fieldName) {
  //   return IntrinsicHeight(
  //     child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.stretch,
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           _buildTitle(title, fieldName, width: 80),
  //           _buildCell(fieldName, controller.sectionDModel.boysSindhi),
  //           _buildCell(fieldName, controller.sectionDModel.girlsSindhi),
  //           _buildCell(fieldName, controller.sectionDModel.totalSindhi),
  //           _buildCell(fieldName, controller.sectionDModel.muslimSindhi),
  //           _buildCell(fieldName, controller.sectionDModel.nonMuslimSindhi),
  //           _buildCell(fieldName, controller.sectionDModel.boysUrdu),
  //           _buildCell(fieldName, controller.sectionDModel.girlsUrdu),
  //           _buildCell(fieldName, controller.sectionDModel.totalUrdu),
  //           _buildCell(fieldName, controller.sectionDModel.muslimUrdu),
  //           _buildCell(fieldName, controller.sectionDModel.nonMuslimUrdu),
  //           _buildCell(fieldName, controller.sectionDModel.boysEnglish),
  //           _buildCell(fieldName, controller.sectionDModel.girlsEnglish),
  //           _buildCell(fieldName, controller.sectionDModel.totalEnglish),
  //           _buildCell(fieldName, controller.sectionDModel.muslimEnglish),
  //           _buildCell(fieldName, controller.sectionDModel.nonMuslimEnglish),
  //           _buildCell(fieldName, controller.sectionDModel.urduMotherTongue),
  //           _buildCell(fieldName, controller.sectionDModel.sindhiMotherTongue),
  //         ]),
  //   );
  // }

  // IntrinsicHeight _buildEnrollmentHeading() {
  //   return IntrinsicHeight(
  //     child: Row(
  //         crossAxisAlignment: CrossAxisAlignment.stretch,
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           _buildTitle('Class', '', width: 80),
  //           _buildTitle('Boys Sindhi', ''),
  //           _buildTitle('Girls Sindhi', ''),
  //           _buildTitle('Total', ''),
  //           _buildTitle('Muslim Sindhi', ''),
  //           _buildTitle('Non-Muslim Sindhi', ''),
  //           _buildTitle('Boys Urdu', ''),
  //           _buildTitle('Girls Urdu', ''),
  //           _buildTitle('Total', ''),
  //           _buildTitle('Muslim Urdu', ''),
  //           _buildTitle('Non-Muslim Urdu', ''),
  //           _buildTitle('Boys English', ''),
  //           _buildTitle('Girls English', ''),
  //           _buildTitle('Total', ''),
  //           _buildTitle('Muslim English', ''),
  //           _buildTitle('Non-Muslim English', ''),
  //           _buildTitle('Urdu Mother Tongue', ''),
  //           _buildTitle('Sindhi Mother Tongue', ''),
  //         ]),
  //   );
  // }



  Widget _buildTitle(String title, String fieldName, {double width = 55}){
    return GestureDetector(
      onTap: ()=> controller.selectedRow.value = fieldName,
      child: Container(
        width: width,
        color: controller.selectedRow.value == fieldName ? kAppbarColor : kFieldBorderColor,
        margin: EdgeInsets.all(1),
        padding: EdgeInsets.all(2),
        child: Text(title,
          style: TextStyle(),

        ),
      ),
    );

  }

  Widget _buildCell(String fieldName, GradesModel grades, {double width = 55}){
    return GestureDetector(
      onTap: ()=> controller.onTapEditCell(fieldName, grades),
      child: Container(
        width: width,
        color: controller.selectedRow.value == fieldName ? kAppbarColor : kLightGreyColor,
        margin: EdgeInsets.all(1),
        padding: EdgeInsets.all(2),
        alignment: Alignment.center,
        child: Text(grades.getValue(fieldName)),
      ),
    );

  }



}
