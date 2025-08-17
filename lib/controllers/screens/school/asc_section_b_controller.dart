import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:rsu_mobile/models/asc_model.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import 'package:rsu_mobile/utils/text_filter.dart';

import '../../../local_db/services/school/asc_section_b_floor_service.dart';
import '../../../models/asc_form/asc_section_b_model.dart';
import '../../../ui/widgets/custom_progress_dialog.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/log.dart';
import '../../widgets/multi_selection_checkbox_controller.dart';
import '../../widgets/text_field_manager.dart';

class AscSectionBController {

  // TFM
  final TextFieldManager schoolAreaTFM = TextFieldManager('Total Area of School in (Sqft)', filter: TextFilter.number, length: 6);
  final TextFieldManager noOfRoomsTFM = TextFieldManager('Total number of rooms in School', filter: TextFilter.number, length: 3);
  final TextFieldManager primaryTFM = TextFieldManager('Primary', filter: TextFilter.number, length: 3, mandatory: false);
  final TextFieldManager postPrimaryTFM = TextFieldManager('Post Primary', filter: TextFilter.number, length: 3, mandatory: false);
  final TextFieldManager totalsRoomsTFM = TextFieldManager('Total Class Rooms', filter: TextFilter.number, length: 4, mandatory: false);
  final TextFieldManager sharedBuildingSemisTFM = TextFieldManager(
      'If shared building with other Gov\'t School building,\nSEMIS ID:', filter: TextFilter.number, length: 9);


  // Dropdown
  final DropdownController buildingAvailabilityDDC = DropdownController(title: 'Availability of Building', items: RxList(DummyData.getYesNoChoices));
  final DropdownController buildingOwnershipDDC = DropdownController(title: 'Building Ownership', items: RxList(DummyData.getBuildingOwnership));
  final DropdownController isSchoolSecurityTypeDDC = DropdownController(
      title: 'Does the school has security arrangement?', items: RxList(DummyData.getYesNoChoices));

  // Multi-select-checkbox
  final MultiSelectionCheckboxController typeOfBuildingMSC = MultiSelectionCheckboxController(
      title: 'Type of building', items: RxList(DummyData.getBuildingType), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController buildingConditionMSC = MultiSelectionCheckboxController(
      title: 'Condition of Building', items: RxList(DummyData.getBuildingCondition), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isSchoolMainGateMSC = MultiSelectionCheckboxController(
      title: 'Does the school has main gate installed?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController ifHasSecurityMSC = MultiSelectionCheckboxController(
      title: 'If Yes then', items: RxList(DummyData.getIfHasSecurity), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController hasRoomFacilitiesMSC = MultiSelectionCheckboxController(
      title: 'Does the school has day‐care room facility available?',
      items: RxList(DummyData.getYesNoChoices),
      selectedItems: RxList(),
      maxSelection: 1);

  AscSectionBModel infrastructureModel = AscSectionBModel();

  RxBool isRoomAdded = false.obs;


  Future<AscSectionBModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateAscSectionB()) {
      infrastructureModel
        ..ascId = ascId
        ..totalArea = schoolAreaTFM.controller.text
        ..totalRooms = noOfRoomsTFM.controller.text
        ..primary = primaryTFM.controller.text
        ..postPrimary = postPrimaryTFM.controller.text
        ..totalClassRooms = totalsRoomsTFM.controller.text
        ..sharedBuildingSemisId = sharedBuildingSemisTFM.controller.text
        ..buildingAvailability = buildingAvailabilityDDC.selectedItem.value?.title ?? ''
        ..buildingOwnership = buildingOwnershipDDC.selectedItem.value?.title ?? ''
        ..buildingOwnershipOtherSpecify = buildingOwnershipDDC.otherTFController.text
        ..typeOfBuilding = typeOfBuildingMSC.allSelectedItemTitles
        ..buildingCondition = buildingConditionMSC.allSelectedItemTitles
        ..isSchoolSecurityType = isSchoolSecurityTypeDDC.selectedItem.value?.title ?? ''
        ..isSchoolMainGate = isSchoolMainGateMSC.allSelectedItemTitles
        ..ifHasSecurity = ifHasSecurityMSC.allSelectedItemTitles
        ..ifHasSecurityOtherSpecify = ifHasSecurityMSC.otherTFController.text
        ..hasRoomFacilities = hasRoomFacilitiesMSC.allSelectedItemTitles;
      Log.debug('populateSectionBData Added: ${infrastructureModel.toJson()}', tag: "ASC_SECTION_B_CONTROLLER");
      infrastructureModel.id = await saveToLocalDB(infrastructureModel);
      return infrastructureModel;
    }
    return AscSectionBModel();
  }

  bool validateAscSectionB() {
    bool isValid = true;
    if(infrastructureModel.buildingAvailability.isYes){
      if (buildingOwnershipDDC.selectedItem.value?.id == "2") {
        isValid &= sharedBuildingSemisTFM.validate();
      }
      isValid &= typeOfBuildingMSC.validate();
      isValid &= buildingConditionMSC.validate();
      isValid &= isSchoolMainGateMSC.validate();
      isValid &= isSchoolSecurityTypeDDC.validate();
      if (isSchoolSecurityTypeDDC.selectedItem.value?.id == "1") {
        isValid &= ifHasSecurityMSC.validate();
      }
      isValid &= hasRoomFacilitiesMSC.validate();
      isValid &= schoolAreaTFM.validate();
      isValid &= noOfRoomsTFM.validate();
      isValid &= primaryTFM.validate();
      isValid &= postPrimaryTFM.validate();
      isValid &= totalsRoomsTFM.validate();
    }
    return isValid;
  }

  void populateSectionBData(AscSectionBModel infrastructure) async {
    infrastructureModel = infrastructure;
    Log.debug('paa: ${infrastructure.toJson()}', tag: "ASC_SECTION_B_CONTROLLER");
    if(infrastructure.buildingAvailability.isYes){
      buildingAvailabilityDDC.selectedItem.value = DummyData.getYesNoChoices.firstWhereOrNull((item) => item.title == infrastructure.buildingAvailability);
      buildingOwnershipDDC.selectedItem.value = DummyData.getBuildingOwnership.firstWhereOrNull((item) => item.title == infrastructure.buildingOwnership);
      if(buildingOwnershipDDC.selectedItem.value?.id == "2") {
        sharedBuildingSemisTFM.controller.text = infrastructure.sharedBuildingSemisId;
      }
      buildingOwnershipDDC.otherTFController.controller.text = infrastructure.buildingOwnershipOtherSpecify;
      typeOfBuildingMSC.selectItemsFromTitles(infrastructure.typeOfBuilding);
      buildingConditionMSC.selectItemsFromTitles(infrastructure.buildingCondition);
      isSchoolMainGateMSC.selectItemsFromTitles(infrastructure.isSchoolMainGate);
      isSchoolSecurityTypeDDC.selectedItem.value = DummyData.getYesNoChoices.firstWhereOrNull((item) => item.title == infrastructure.isSchoolSecurityType);
      if(infrastructure.isSchoolSecurityType.isYes) {
        ifHasSecurityMSC.selectItemsFromTitles(infrastructure.ifHasSecurity);
      }
      hasRoomFacilitiesMSC.selectItemsFromTitles(infrastructure.hasRoomFacilities);
      schoolAreaTFM.controller.text = infrastructure.totalArea;
      noOfRoomsTFM.controller.text = infrastructure.totalRooms;
      primaryTFM.controller.text = infrastructure.primary;
      postPrimaryTFM.controller.text = infrastructure.postPrimary;
      totalsRoomsTFM.controller.text = infrastructure.totalClassRooms;
      isRoomAdded.value = noOfRoomsTFM.controller.text.isNotEmpty;
    }

  }


  Future<int> saveToLocalDB(AscSectionBModel ascSectionB) async {
    int ascSectionBId = await AscSectionBFloorService().saveOrUpdateAscSectionB(ascSectionB: ascSectionB);
    return ascSectionBId;
  }

  void removeFocus() {
    schoolAreaTFM.removeFocus;
    noOfRoomsTFM.removeFocus;
    primaryTFM.removeFocus;
    postPrimaryTFM.removeFocus;
    totalsRoomsTFM.removeFocus;
    sharedBuildingSemisTFM.removeFocus;
    buildingOwnershipDDC.otherTFController.removeFocus;
    isSchoolSecurityTypeDDC.otherTFController.removeFocus;
  }
}

