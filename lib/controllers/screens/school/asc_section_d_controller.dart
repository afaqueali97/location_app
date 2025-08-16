import 'package:get/get.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_d_model.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/text_field_manager.dart' show TextFieldManager;

class AscSectionDController {

  final TextFieldManager studentsWithBirthCertificateTFM = TextFieldManager('How many children enrolled in the school have Birth Certificate', filter: TextFilter.number, length: 6, mandatory: false);
  final TextFieldManager studentsWithBFormTFM = TextFieldManager('How many children enrolled in the school through B‐Form', filter: TextFilter.number, length: 6, mandatory: false);

  final TextFieldManager classOneWithEceLastYearTFM = TextFieldManager('How many children enrolled in class one have studied ECE class last year', filter: TextFilter.number, length: 6, mandatory: false);
  final TextFieldManager classOneWithKachiLastYearTFM = TextFieldManager('How many children enrolled in class one have studied Kachi class last year', filter: TextFilter.number, length: 6, mandatory: false);

  final TextFieldManager sindhiMediumEnrollmentTFM = TextFieldManager('Sindhi Medium Enrollment', filter: TextFilter.number, mandatory: false);
  final TextFieldManager urduMediumEnrollmentTFM = TextFieldManager('Urdu Medium Enrollment', filter: TextFilter.number, mandatory: false);
  final TextFieldManager englishMediumEnrollmentTFM = TextFieldManager('English Medium Enrollment', filter: TextFilter.number, mandatory: false);


  final TextFieldManager totalRepeatersTFM = TextFieldManager('Total Repeaters', filter: TextFilter.number, mandatory: false);

  AscSectionDModel sectionDModel = AscSectionDModel();

  RxString selectedRow = ''.obs;


  Future<AscSectionDModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateSectionHSection()) {
      sectionDModel
        ..ascId = ascId
        ..studentsWithBirthCertificate = studentsWithBirthCertificateTFM.controller.text
        ..studentsWithBForm = studentsWithBFormTFM.controller.text
        ..classOneWithEceLastYear = classOneWithEceLastYearTFM.controller.text
        ..classOneWithKachiLastYear = classOneWithKachiLastYearTFM.controller.text
        ..sindhiMediumEnrollment = sindhiMediumEnrollmentTFM.controller.text
        ..urduMediumEnrollment = urduMediumEnrollmentTFM.controller.text
        ..englishMediumEnrollment = englishMediumEnrollmentTFM.controller.text;

      sectionDModel.totalRepeaters = totalRepeatersTFM.controller.text;

      sectionDModel.id = await saveToLocalDB(sectionDModel);
      return sectionDModel;
    }
    return AscSectionDModel();
  }

  bool validateSectionHSection() {
    bool isValid = true;
    isValid &= studentsWithBirthCertificateTFM.validate();
    isValid &= studentsWithBFormTFM.validate();
    isValid &= classOneWithEceLastYearTFM.validate();
    isValid &= classOneWithKachiLastYearTFM.validate();
    isValid &= sindhiMediumEnrollmentTFM.validate();
    isValid &= urduMediumEnrollmentTFM.validate();
    isValid &= englishMediumEnrollmentTFM.validate();
    isValid &= totalRepeatersTFM.validate();

    return isValid;
  }

  void populateGeneralInfoData(AscSectionDModel sectionDModel) {
    this.sectionDModel = sectionDModel;
    studentsWithBirthCertificateTFM.controller.text = sectionDModel.studentsWithBirthCertificate;
    studentsWithBFormTFM.controller.text = sectionDModel.studentsWithBForm;
    classOneWithEceLastYearTFM.controller.text = sectionDModel.classOneWithEceLastYear;
    classOneWithKachiLastYearTFM.controller.text = sectionDModel.classOneWithKachiLastYear;
    totalRepeatersTFM.controller.text = sectionDModel.totalRepeaters;
    sindhiMediumEnrollmentTFM.controller.text = sectionDModel.sindhiMediumEnrollment;
    urduMediumEnrollmentTFM.controller.text = sectionDModel.urduMediumEnrollment;
    englishMediumEnrollmentTFM.controller.text = sectionDModel.englishMediumEnrollment;
  }

  Future<int> saveToLocalDB(AscSectionDModel sectionHModel) async {
    // return await SectionHFloorService().saveOrUpdateSectionH(
    //   sectionD: sectionHModel,
    // );
    return 0;
  }

  void removeFocus() {
    studentsWithBirthCertificateTFM.removeFocus;
    studentsWithBFormTFM.removeFocus;
    classOneWithEceLastYearTFM.removeFocus;
    classOneWithKachiLastYearTFM.removeFocus;
    totalRepeatersTFM.removeFocus;
    sindhiMediumEnrollmentTFM.removeFocus;
    urduMediumEnrollmentTFM.removeFocus;
    englishMediumEnrollmentTFM.removeFocus;
  }

  void onTapEditCell(String fieldName, GradesModel grades) {
    if(fieldName == 'total')return;
    selectedRow.value = fieldName;

    CustomDialogs().confirmationDialog(value:grades.getValue(fieldName), yesFunction: (value){
      grades.setValue(fieldName, value);
      selectedRow.refresh();
    });
  }



}
