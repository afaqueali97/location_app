import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_g_model.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import '../../../local_db/services/school/asc_g_section_floor_service.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/dummy_data.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/text_field_manager.dart' show TextFieldManager;

class AscSectionGController {

  final MultiSelectionCheckboxController schoolAttackedDuringYearMSC = MultiSelectionCheckboxController(title: 'Please indicate if during the year school was attacked?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1,mandatory: false);
  final MultiSelectionCheckboxController incidentRegisteredWithPoliceMSC = MultiSelectionCheckboxController(title: 'Was the incident registered with Police?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1,mandatory: false);
  final MultiSelectionCheckboxController anyIncidenceOfCorporalPunishmentMSC = MultiSelectionCheckboxController(title: 'Please indicate if there is any incidence of corporal punishment?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1, mandatory: false);
  final MultiSelectionCheckboxController corporalPunishmentReportedMSC = MultiSelectionCheckboxController(title: 'Was the incidence of corporal punishment reported to the higher authorities?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1, mandatory: false);

  final TextFieldManager noOfAttacksTFM = TextFieldManager('No. of attacks',filter: TextFilter.number,length: 2);
  final TextFieldManager noOfComplaintsTFM = TextFieldManager('No. of complaints',filter: TextFilter.number,mandatory: false,length: 3);

  final DropdownController victimOfAttackDDC = DropdownController(title: 'If yes then victim of attack?', items: RxList(DummyData.getVictimAttackData));

  AscSectionGModel sectionGModel = AscSectionGModel();

  Future<AscSectionGModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateAscSectionG()) {
      sectionGModel
        ..ascId = ascId
        ..schoolAttackedDuringYear = schoolAttackedDuringYearMSC.allSelectedItemTitles
        ..noOfAttacks = noOfAttacksTFM.controller.text
        ..victimOfAttack = victimOfAttackDDC.selectedItem.value?.title ?? ''
        ..incidentRegisteredWithPolice = incidentRegisteredWithPoliceMSC.allSelectedItemTitles
        ..anyIncidenceOfCorporalPunishment = anyIncidenceOfCorporalPunishmentMSC.allSelectedItemTitles
        ..noOfComplaints = noOfComplaintsTFM.controller.text
        ..corporalPunishmentReported = corporalPunishmentReportedMSC.allSelectedItemTitles;

      sectionGModel.id = await saveToLocalDB(sectionGModel);
      return sectionGModel;
    }
    return AscSectionGModel();
  }

  bool validateAscSectionG() {
    bool isValid = true;
    isValid &= schoolAttackedDuringYearMSC.validate();
    if(schoolAttackedDuringYearMSC.selectedItem.title.isYes){
      isValid &= noOfAttacksTFM.validate();
      isValid &= victimOfAttackDDC.validate();
    }
    isValid &= incidentRegisteredWithPoliceMSC.validate();
    isValid &= anyIncidenceOfCorporalPunishmentMSC.validate();
    isValid &= corporalPunishmentReportedMSC.validate();
    return isValid;
  }

  void populateSectionGData(AscSectionGModel sectionGModel) {
    this.sectionGModel = sectionGModel;
    schoolAttackedDuringYearMSC.selectItemsFromTitles(sectionGModel.schoolAttackedDuringYear);
    incidentRegisteredWithPoliceMSC.selectItemsFromTitles(sectionGModel.anyIncidenceOfCorporalPunishment);
    anyIncidenceOfCorporalPunishmentMSC.selectItemsFromTitles(sectionGModel.anyIncidenceOfCorporalPunishment);
    corporalPunishmentReportedMSC.selectItemsFromTitles(sectionGModel.corporalPunishmentReported);
    noOfAttacksTFM.controller.text = sectionGModel.noOfAttacks;
    noOfComplaintsTFM.controller.text = sectionGModel.noOfComplaints;
    victimOfAttackDDC.selectedItem.value = victimOfAttackDDC.items.firstWhereOrNull((item) => item.title == sectionGModel.victimOfAttack);
  }

  Future<int> saveToLocalDB(AscSectionGModel sectionGModel) async {
    return await AscSectionGFloorService().saveOrUpdateAscSectionG(
      sectionG: sectionGModel,
    );
  }

  void removeFocus() {
    noOfAttacksTFM.removeFocus;
    noOfComplaintsTFM.removeFocus;
  }
}
