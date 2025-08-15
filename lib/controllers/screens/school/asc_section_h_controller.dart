import 'package:rsu_mobile/models/asc_form/asc_section_h_model.dart';
import '../../../local_db/services/school/asc_section_floor_service.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/text_field_manager.dart' show TextFieldManager;

class AscSectionHController {
  // teaching staff fields
  final TextFieldManager govtMaleTeacher = TextFieldManager(
    'Government Male Teacher(s)',
    filter: TextFilter.number,
  );
  final TextFieldManager govtFemaleTeacher = TextFieldManager(
    'Government Female Teacher(s)',
    filter: TextFilter.number,
  );
  final TextFieldManager nonGovtMaleTeacher = TextFieldManager(
    'Non-Government Male Teacher(s)',
    filter: TextFilter.number,
  );
  final TextFieldManager nonGovtFemaleTeacher = TextFieldManager(
    'Non-Government Female Teacher(s)',
    filter: TextFilter.number,
  );
  final TextFieldManager totalTeachers = TextFieldManager(
    'Total Teachers',
    filter: TextFilter.number,
  );

  // non-teaching staff fields
  final TextFieldManager nonTeachingMaleStaff = TextFieldManager(
    'Non-Teaching Male Staff',
    filter: TextFilter.number,
  );
  final TextFieldManager nonTeachingFemaleStaff = TextFieldManager(
    'Non-Teaching Female Staff',
    filter: TextFilter.number,
  );
  final TextFieldManager totalNonTeachingStaff = TextFieldManager(
    'Total Non-Teaching Staff',
    filter: TextFilter.number,
  );

  SectionHModel sectionHModel = SectionHModel();


  void calculateTotalTeachers() {
    int maleGov = int.tryParse(govtMaleTeacher.controller.text) ?? 0;
    int femaleGov = int.tryParse(govtFemaleTeacher.controller.text) ?? 0;
    int maleNonGov = int.tryParse(nonGovtMaleTeacher.controller.text) ?? 0;
    int femaleNonGov = int.tryParse(nonGovtFemaleTeacher.controller.text) ?? 0;

    int total = maleGov + femaleGov + maleNonGov + femaleNonGov;
    totalTeachers.controller.text = total.toString();
  }

  void calculateTotalNonTeachingStaff() {
    int male = int.tryParse(nonTeachingMaleStaff.controller.text) ?? 0;
    int female = int.tryParse(nonTeachingFemaleStaff.controller.text) ?? 0;

    int total = male + female;
    totalNonTeachingStaff.controller.text = total.toString();
  }

  Future<SectionHModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateSectionHSection()) {
      sectionHModel
        ..ascId = ascId
        ..governmentMaleTeachers = govtMaleTeacher.controller.text
        ..governmentFemaleTeachers = govtFemaleTeacher.controller.text
        ..nonGovernmentMaleTeachers = nonGovtMaleTeacher.controller.text
        ..nonGovernmentFemaleTeachers = nonGovtFemaleTeacher.controller.text
        ..totalTeachers = totalTeachers.controller.text
        ..nonTeachingMaleStaff = nonTeachingMaleStaff.controller.text
        ..nonTeachingFemaleStaff = nonTeachingFemaleStaff.controller.text
        ..totalNonTeachingStaff = totalNonTeachingStaff.controller.text;

      sectionHModel.id = await saveToLocalDB(sectionHModel);
      return sectionHModel;
    }
    return SectionHModel();
  }

  bool validateSectionHSection() {
    bool isValid = true;

    isValid &= govtMaleTeacher.validate();
    isValid &= govtFemaleTeacher.validate();
    isValid &= nonGovtMaleTeacher.validate();
    isValid &= nonGovtFemaleTeacher.validate();
    isValid &= totalTeachers.validate();
    isValid &= nonTeachingMaleStaff.validate();
    isValid &= nonTeachingFemaleStaff.validate();
    isValid &= totalNonTeachingStaff.validate();

    return isValid;
  }

  void populateGeneralInfoData(SectionHModel sectionHModel) {
    this.sectionHModel = sectionHModel;
    govtMaleTeacher.controller.text = sectionHModel.governmentMaleTeachers;
    govtFemaleTeacher.controller.text = sectionHModel.governmentFemaleTeachers;
    nonGovtMaleTeacher.controller.text = sectionHModel.nonGovernmentMaleTeachers;
    nonGovtFemaleTeacher.controller.text = sectionHModel.nonGovernmentFemaleTeachers;
    totalTeachers.controller.text = sectionHModel.totalTeachers;
    nonTeachingMaleStaff.controller.text = sectionHModel.nonTeachingMaleStaff;
    nonTeachingFemaleStaff.controller.text = sectionHModel.nonTeachingFemaleStaff;
    totalNonTeachingStaff.controller.text = sectionHModel.totalNonTeachingStaff;
  }

  Future<int> saveToLocalDB(SectionHModel sectionHModel) async {
    return await SectionHFloorService().saveOrUpdateSectionH(
      sectionH: sectionHModel,
    );
  }

  void removeFocus() {
    govtMaleTeacher.removeFocus;
    govtFemaleTeacher.removeFocus;
    nonGovtMaleTeacher.removeFocus;
    nonGovtFemaleTeacher.removeFocus;
    totalTeachers.removeFocus;
    nonTeachingMaleStaff.removeFocus;
    nonTeachingFemaleStaff.removeFocus;
    totalNonTeachingStaff.removeFocus;
  }
}
