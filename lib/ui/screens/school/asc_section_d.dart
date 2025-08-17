import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_d_controller.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/custom_table.dart';
import 'package:rsu_mobile/utils/colors.dart';
import '../../widgets/general_text_field.dart';

class AscSectionD extends StatelessWidget {
  final AscSectionDController controller;
  const AscSectionD({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        CustomSectionHeader(title: "Enrollment Status at the time of visit"),
        GeneralTextField(tfManager: controller.studentsWithBirthCertificateTFM),
        GeneralTextField(tfManager: controller.studentsWithBFormTFM),

        CustomSectionHeader(title: "How many children enrolled in class one have studied ECE/Kachi class last year"),
        GeneralTextField(tfManager: controller.classOneWithEceLastYearTFM),
        GeneralTextField(tfManager: controller.classOneWithKachiLastYearTFM),

        CustomSectionHeader(title: "Medium wise Enrollment"),
        GeneralTextField(tfManager: controller.sindhiMediumEnrollmentTFM),
        GeneralTextField(tfManager: controller.urduMediumEnrollmentTFM),
        GeneralTextField(tfManager: controller.englishMediumEnrollmentTFM),

        CustomSectionHeader(title: 'Gender Class and Religion Wise Enrollment'),
        _buildEnrollmentTable(),

        CustomSectionHeader(title: 'Repeaters'),


        CustomTable(
          cellWidth: 70,
          titleWidth: 70,
          title: 'Repeaters Record',
          tableName: 'Gender',
          headings: {
            'Class-IV':'classFour',
            'Class-V':'classFive',
            'Class-VI':'classSix',
            'Class-VII':'classSeven',
            'Class-III':'classEight',
            'Total':'total',
          },
          data: {
            'Boys' : controller.sectionDModel.repeaterBoys,
            'Girls' : controller.sectionDModel.repeaterGirls,
          },
          onDataChanged: (){
            controller.totalRepeatersTFM.controller.text = "${controller.sectionDModel.repeaterBoys.total + controller.sectionDModel.repeaterGirls.total}";
          },
        ),

        SizedBox(height: 24),
        GeneralTextField(tfManager: controller.totalRepeatersTFM, readOnly: true),

      ],
    );
  }



  Widget _buildEnrollmentTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Obx(() =>
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: kBlackColor, width: 2),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              children: [
                Visibility(visible: controller.selectedRow.value.isEmpty, child: Container()),
                _buildEnrollmentHeading(),
                _buildEnrollmentRow('ECE', 'ece'),
                _buildEnrollmentRow('Kachi', 'kachi'),
                _buildEnrollmentRow('Class-I', 'classOne'),
                _buildEnrollmentRow('Class-II', 'classTwo'),
                _buildEnrollmentRow('Class-III', 'classThree'),
                _buildEnrollmentRow('Class-IV', 'classFour'),
                _buildEnrollmentRow('Class-V', 'classFive'),
                _buildEnrollmentRow('Class-VI', 'classSix'),
                _buildEnrollmentRow('Class-VII', 'classSeven'),
                _buildEnrollmentRow('Class-VIII', 'classEight'),
                _buildEnrollmentRow('Class-IX Arts-General', 'classNineArtsGeneral'),
                _buildEnrollmentRow('Class-IX Computer', 'classNineComputer'),
                _buildEnrollmentRow('Class-IX Biology', 'classNineBiology'),
                _buildEnrollmentRow('Class-IX Commerce', 'classNineCommerce'),
                _buildEnrollmentRow('Class-IX Others', 'classNineOthers'),
                _buildEnrollmentRow('Class-X Arts-General', 'classTenArtsGeneral'),
                _buildEnrollmentRow('Class-X Computer', 'classTenComputer'),
                _buildEnrollmentRow('Class-X Biology', 'classTenBiology'),
                _buildEnrollmentRow('Class-X Commerce', 'classTenCommerce'),
                _buildEnrollmentRow('Class-X Others', 'classTenOthers'),
                _buildEnrollmentRow('Class-XI Arts-General', 'classElevenArtsGeneral'),
                _buildEnrollmentRow('Class-XI Computer', 'classElevenComputer'),
                _buildEnrollmentRow('Class-XI Pre-Medical', 'classElevenPreMedical'),
                _buildEnrollmentRow('Class-XI Pre-Engineering', 'classElevenPreEngineering'),
                _buildEnrollmentRow('Class-XI Commerce', 'classElevenCommerce'),
                _buildEnrollmentRow('Class-XI Others', 'classElevenOthers'),
                _buildEnrollmentRow('Class-XII Arts-General', 'classTwelveArtsGeneral'),
                _buildEnrollmentRow('Class-XII Computer', 'classTwelveComputer'),
                _buildEnrollmentRow('Class-XII Pre-Medical', 'classTwelvePreMedical'),
                _buildEnrollmentRow('Class-XII Pre-Engineering', 'classTwelvePreEngineering'),
                _buildEnrollmentRow('Class-XII Commerce', 'classTwelveCommerce'),
                _buildEnrollmentRow('Class-XII Others', 'classTwelveOthers'),
                _buildEnrollmentRow('Total', 'total'),
              ],
            ),
          ),
      ),
    );
  }


  IntrinsicHeight _buildEnrollmentRow(String title, String fieldName) {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(title, fieldName, width: 80),
            _buildCell(fieldName, controller.sectionDModel.boysSindhi),
            _buildCell(fieldName, controller.sectionDModel.girlsSindhi),
            _buildCell(fieldName, controller.sectionDModel.totalSindhi),
            _buildCell(fieldName, controller.sectionDModel.muslimSindhi),
            _buildCell(fieldName, controller.sectionDModel.nonMuslimSindhi),
            _buildCell(fieldName, controller.sectionDModel.boysUrdu),
            _buildCell(fieldName, controller.sectionDModel.girlsUrdu),
            _buildCell(fieldName, controller.sectionDModel.totalUrdu),
            _buildCell(fieldName, controller.sectionDModel.muslimUrdu),
            _buildCell(fieldName, controller.sectionDModel.nonMuslimUrdu),
            _buildCell(fieldName, controller.sectionDModel.boysEnglish),
            _buildCell(fieldName, controller.sectionDModel.girlsEnglish),
            _buildCell(fieldName, controller.sectionDModel.totalEnglish),
            _buildCell(fieldName, controller.sectionDModel.muslimEnglish),
            _buildCell(fieldName, controller.sectionDModel.nonMuslimEnglish),
            _buildCell(fieldName, controller.sectionDModel.urduMotherTongue),
            _buildCell(fieldName, controller.sectionDModel.sindhiMotherTongue),
          ]),
    );
  }

  IntrinsicHeight _buildEnrollmentHeading() {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle('Class', '', width: 80),
            _buildTitle('Boys Sindhi', ''),
            _buildTitle('Girls Sindhi', ''),
            _buildTitle('Total', ''),
            _buildTitle('Muslim Sindhi', ''),
            _buildTitle('Non-Muslim Sindhi', ''),
            _buildTitle('Boys Urdu', ''),
            _buildTitle('Girls Urdu', ''),
            _buildTitle('Total', ''),
            _buildTitle('Muslim Urdu', ''),
            _buildTitle('Non-Muslim Urdu', ''),
            _buildTitle('Boys English', ''),
            _buildTitle('Girls English', ''),
            _buildTitle('Total', ''),
            _buildTitle('Muslim English', ''),
            _buildTitle('Non-Muslim English', ''),
            _buildTitle('Urdu Mother Tongue', ''),
            _buildTitle('Sindhi Mother Tongue', ''),
          ]),
    );
  }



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
