import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:rsu_mobile/models/asc_model.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/text_filter.dart';

import '../../../local_db/services/school/asc_b_section_floor_service.dart';
import '../../../models/asc_form/asc_section_b_model.dart';
import '../../../ui/widgets/custom_progress_dialog.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../widgets/multi_selection_checkbox_controller.dart';
import '../../widgets/text_field_manager.dart';

class AscSectionBController {

  // TFM
  final TextFieldManager schoolAreaTFM = TextFieldManager('Total Area of School in (Sqft)', filter: TextFilter.number, length: 6);
  final TextFieldManager noOfRoomsTFM = TextFieldManager('Total number of rooms in School', filter: TextFilter.number, length: 3, hint: '999');
  final TextFieldManager primaryTFM = TextFieldManager('Primary', filter: TextFilter.number, length: 3, mandatory: false, hint: '999');
  final TextFieldManager postPrimaryTFM = TextFieldManager('Post Primary', filter: TextFilter.number, length: 3, mandatory: false, hint: '999');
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


  Future<void> loadLocationData() async {

  }


  Future<AscSectionBModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateGeneralInfoSection()) {
      infrastructureModel
        ..ascId = ascId
        ..totalArea = schoolAreaTFM.controller.text
        ..totalRooms = noOfRoomsTFM.controller.text
        ..primary = primaryTFM.controller.text
        ..postPrimary = postPrimaryTFM.controller.text
        ..totalClassRooms = totalsRoomsTFM.controller.text
        ..sharedBuildingSemisId = sharedBuildingSemisTFM.controller.text
        ..buildingAvailability = buildingAvailabilityDDC.selectedItem.value?.id ?? ''
        ..buildingOwnership = buildingOwnershipDDC.selectedItem.value?.id ?? ''
        ..typeOfBuilding = typeOfBuildingMSC.allSelectedItemTitles
        ..buildingCondition = buildingConditionMSC.allSelectedItemTitles
        ..isSchoolSecurityType = isSchoolSecurityTypeDDC.selectedItem.value?.title ?? ''
        ..isSchoolMainGate = isSchoolMainGateMSC.allSelectedItemTitles
        ..ifHasSecurity = ifHasSecurityMSC.allSelectedItemTitles
        ..hasRoomFacilities = hasRoomFacilitiesMSC.allSelectedItemTitles;

      infrastructureModel.id = await saveToLocalDB(infrastructureModel);
      return infrastructureModel;
    }
    return AscSectionBModel();
  }

  bool validateGeneralInfoSection() {
    bool isValid = true;

    isValid &= schoolAreaTFM.validate();
    isValid &= noOfRoomsTFM.validate();
    isValid &= primaryTFM.validate();
    isValid &= postPrimaryTFM.validate();
    isValid &= totalsRoomsTFM.validate();
    isValid &= sharedBuildingSemisTFM.validate();
    isValid &= buildingAvailabilityDDC.validate();
    isValid &= buildingOwnershipDDC.validate();
    isValid &= isSchoolSecurityTypeDDC.validate();
    isValid &= typeOfBuildingMSC.validate();
    isValid &= buildingConditionMSC.validate();
    isValid &= isSchoolMainGateMSC.validate();
    isValid &= ifHasSecurityMSC.validate();
    isValid &= hasRoomFacilitiesMSC.validate();

    return isValid;
  }

  void populateSectionBData(AscSectionBModel infrastructure) async {
    infrastructureModel = infrastructure;
    schoolAreaTFM.controller.text = infrastructureModel.totalArea;
    noOfRoomsTFM.controller.text = infrastructureModel.totalRooms;
    primaryTFM.controller.text = infrastructureModel.primary;
    postPrimaryTFM.controller.text = infrastructureModel.postPrimary;
    totalsRoomsTFM.controller.text = infrastructureModel.totalClassRooms;
    sharedBuildingSemisTFM.controller.text = infrastructureModel.sharedBuildingSemisId;
    buildingAvailabilityDDC.selectedItem.value = buildingAvailabilityDDC.items.firstWhereOrNull((item) => item.title == infrastructureModel.buildingAvailability);
    buildingOwnershipDDC.selectedItem.value = buildingOwnershipDDC.items.firstWhereOrNull((item) => item.title == infrastructureModel.buildingOwnership);
    isSchoolSecurityTypeDDC.selectedItem.value = isSchoolSecurityTypeDDC.items.firstWhereOrNull((item) => item.title == infrastructureModel.isSchoolSecurityType);
    typeOfBuildingMSC.selectItemsFromTitles(infrastructureModel.typeOfBuilding);
    buildingConditionMSC.selectItemsFromTitles(infrastructureModel.buildingCondition);
    isSchoolMainGateMSC.selectItemsFromTitles(infrastructureModel.isSchoolMainGate);
    ifHasSecurityMSC.selectItemsFromTitles(infrastructureModel.ifHasSecurity);
    hasRoomFacilitiesMSC.selectItemsFromTitles(infrastructureModel.hasRoomFacilities);

  }


  Future<int> saveToLocalDB(AscSectionBModel ascSectionB) async {
    int giIdId = await AscSectionBFloorService().saveOrUpdateAscSectionB(ascSectionB: ascSectionB);
    return giIdId;
  }

  void removeFocus() {
    schoolAreaTFM.removeFocus;
    noOfRoomsTFM.removeFocus;
    primaryTFM.removeFocus;
    postPrimaryTFM.removeFocus;
    totalsRoomsTFM.removeFocus;
    sharedBuildingSemisTFM.removeFocus;
  }
}

