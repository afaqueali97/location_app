import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_e_model.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/text_field_manager.dart' show TextFieldManager;

class AscSectionEController {

  final MultiSelectionCheckboxController isMinorityStudentsEnrolledMSC = MultiSelectionCheckboxController(title: 'Are there any minority students enrolled in school?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final MultiSelectionCheckboxController hasStudentsWithRefugeeMSC = MultiSelectionCheckboxController(title: 'Are there any refugee students enrolled?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final MultiSelectionCheckboxController hasStudentWithSeeingDifficultyMSC = MultiSelectionCheckboxController(title: 'Is there any student enrolled in school with seeing difficulty (even when wearing glasses)?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final MultiSelectionCheckboxController hasStudentsWithHearingDifficultyMSC = MultiSelectionCheckboxController(title: 'Is there any student enrolled in school with hearing difficulty (even when wearing hearing aid)?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final MultiSelectionCheckboxController hasStudentsWithWalkingDifficultyMSC = MultiSelectionCheckboxController(title: 'Is there any student enrolled in school with walking and climbing difficulty?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final MultiSelectionCheckboxController hasStudentsWithRememberingDifficultyMSC = MultiSelectionCheckboxController(title: 'Is there any student enrolled in school with remembering or concentrating difficulty?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final MultiSelectionCheckboxController hasTeachersTrainedForSpecialChildrenMSC = MultiSelectionCheckboxController(title: 'Do the school teacher have received training to teach special children?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);
  final MultiSelectionCheckboxController receivedSpecialChildrenLearningMaterialMSC = MultiSelectionCheckboxController(title: 'Does the school have received teaching and learning material for special children?',selectedItems: RxList(), items: RxList(DummyData.getYesNoChoices), maxSelection: 1);

  final TextFieldManager specialChildrenLearningMaterialSpecifyTFM = TextFieldManager('If yes then Specify');

  AscSectionEModel sectionEModel = AscSectionEModel();

  RxString selectedRow = ''.obs;


  Future<AscSectionEModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateSectionE()) {
      sectionEModel
        ..ascId = ascId
        ..isMinorityStudentsEnrolled = isMinorityStudentsEnrolledMSC.allSelectedItemTitles
        ..hasStudentsWithRefugee = hasStudentsWithRefugeeMSC.allSelectedItemTitles
        ..hasStudentWithSeeingDifficulty = hasStudentWithSeeingDifficultyMSC.allSelectedItemTitles
        ..hasStudentsWithHearingDifficulty = hasStudentsWithHearingDifficultyMSC.allSelectedItemTitles
        ..hasStudentsWithWalkingDifficulty = hasStudentsWithWalkingDifficultyMSC.allSelectedItemTitles
        ..hasStudentsWithRememberingDifficulty = hasStudentsWithRememberingDifficultyMSC.allSelectedItemTitles
        ..hasTeachersTrainedForSpecialChildren = hasTeachersTrainedForSpecialChildrenMSC.allSelectedItemTitles
        ..specialChildrenLearningMaterialSpecify = specialChildrenLearningMaterialSpecifyTFM.text
      ;

      sectionEModel.id = await saveToLocalDB(sectionEModel);
      return sectionEModel;
    }
    return AscSectionEModel();
  }

  bool validateSectionE() {
    bool isValid = true;
    isValid &= isMinorityStudentsEnrolledMSC.validate();
    isValid &= hasStudentsWithRefugeeMSC.validate();
    isValid &= hasStudentWithSeeingDifficultyMSC.validate();
    isValid &= hasStudentsWithHearingDifficultyMSC.validate();
    isValid &= hasStudentsWithWalkingDifficultyMSC.validate();
    isValid &= hasStudentsWithRememberingDifficultyMSC.validate();
    isValid &= hasTeachersTrainedForSpecialChildrenMSC.validate();
    if(hasTeachersTrainedForSpecialChildrenMSC.isYesSelected) {
      isValid &= specialChildrenLearningMaterialSpecifyTFM.validate();
    }

    return isValid;
  }

  void populateSectionE(AscSectionEModel sectionEModel) {
    this.sectionEModel = sectionEModel;
    isMinorityStudentsEnrolledMSC.selectItemsFromTitles(sectionEModel.isMinorityStudentsEnrolled);
    hasStudentsWithRefugeeMSC.selectItemsFromTitles(sectionEModel.hasStudentsWithRefugee);
    hasStudentWithSeeingDifficultyMSC.selectItemsFromTitles(sectionEModel.hasStudentWithSeeingDifficulty);
    hasStudentsWithHearingDifficultyMSC.selectItemsFromTitles(sectionEModel.hasStudentsWithHearingDifficulty);
    hasStudentsWithWalkingDifficultyMSC.selectItemsFromTitles(sectionEModel.hasStudentsWithWalkingDifficulty);
    hasStudentsWithRememberingDifficultyMSC.selectItemsFromTitles(sectionEModel.hasStudentsWithRememberingDifficulty);
    hasTeachersTrainedForSpecialChildrenMSC.selectItemsFromTitles(sectionEModel.hasTeachersTrainedForSpecialChildren);
    specialChildrenLearningMaterialSpecifyTFM.controller.text = sectionEModel.specialChildrenLearningMaterialSpecify;
  }

  Future<int> saveToLocalDB(AscSectionEModel sectionHModel) async {
    // return await SectionHFloorService().saveOrUpdateSectionH(
    //   sectionD: sectionHModel,
    // );
    return 0;
  }

  void removeFocus() {
    specialChildrenLearningMaterialSpecifyTFM.removeFocus;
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
