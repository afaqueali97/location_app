/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_senitation_floor_service.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import 'package:rsu_mobile/utils/log.dart';
import 'package:rsu_mobile/utils/text_filter.dart';

import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/dummy_data.dart';
import '../../widgets/multi_selection_checkbox_controller.dart';

class WashSanitationSectionController {
  final TextFieldManager surveyNumberTFM =
      TextFieldManager('Number', filter: TextFilter.number);
  WashSanitationModel sanitationModel = WashSanitationModel();
  final DropdownController typeOfToiletFacilityDDC = DropdownController(
      title: 'Type of toilet facility',
      items: RxList(DummyData.getTypeOfToiletFacility));
  final DropdownController waterStatusDDC = DropdownController(
    title: 'Water Status',
    items: RxList(DummyData.getWaterStatus),
  );
  final TextFieldManager nonFunctionalTFM = TextFieldManager(
      'Non-functional since (days)',
      filter: TextFilter.number,
      length: 3,
      maxNumber: 365,
      minNumber: 1);
  final TextFieldManager numberOfHHsServedByTheToiletFacilityTFM =
      TextFieldManager('Number of HHs served by the toilet facility',
          filter: TextFilter.number);
  final DropdownController ownershipDDC = DropdownController(
      title: 'Ownership', items: RxList(DummyData.getOwnership));
  final TextFieldManager yearOfConstructionTFM =
      TextFieldManager('Year of construction', filter: TextFilter.number);
  final TextFieldManager accessibilityTFM = TextFieldManager('Accessibility',
      filter: TextFilter.number, minNumber: 1);
  final MultiSelectionCheckboxController culturalAndGenderAppropriatenessMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Cultural and gender appropriateness ',
          maxSelection: 1);
  final DropdownController hasPitLatrinesOrSepticTanksBeenEmptiedDDC =
      DropdownController(
          title: 'Has pit latrines or septic tanks ever been emptied?',
          items: RxList(DummyData.getHasPitLatrinesOrSepticTanksBeenEmptied));
  final DropdownController pitOrSepticEmptyingInfoDDC = DropdownController(
      title:
          'When last time they were emptied, where were the contents emptied to?',
      items: RxList(DummyData.getPitOrSepticEmptyingInfo));
  final DropdownController toiletFacilityWasAffectedByTheFloodsDDC =
      DropdownController(
          title: 'The toilet facility was affected by the floods',
          items: RxList(DummyData.getToiletFacilityWasAffectedByTheFloods));
  final MultiSelectionCheckboxController functionalHandWashingAccessMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title:
              'Functional handWashing facility (a sink and/or a tap, or even bucket) is accessible and not far away',
          maxSelection: 1);
  final MultiSelectionCheckboxController soapAvailableMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Is soap/detergent available for this handwashing facility?',
          maxSelection: 1);
  final MultiSelectionCheckboxController emptiedToTreatmentPlantMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'To a treatment plant',
          maxSelection: 1);
  final MultiSelectionCheckboxController buriedInCoveredPitMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Buried in a coveted pit',
          maxSelection: 1);
  final MultiSelectionCheckboxController buriedInCoveredPitByHHMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Buried in a coveted pit',
          maxSelection: 1);
  final MultiSelectionCheckboxController disposedInOpenOrUncoveredAreaMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'To an uncovered pit, open ground, water body or elsewhere',
          maxSelection: 1);

  Future<WashSanitationModel> onSubmitPressed({required int washId}) async {
    removeFocus();
    if (validateHouseholdSection()) {
      sanitationModel
        ..washId = washId
        ..number = surveyNumberTFM.text
        ..typeOfToiletFacility =
            typeOfToiletFacilityDDC.selectedItem.value.title ?? ''
        ..waterStatus = waterStatusDDC.selectedItem.value.title ?? ''
        ..numberOfHHsServedByTheToiletFacility =
            numberOfHHsServedByTheToiletFacilityTFM.text
        ..ownership = ownershipDDC.selectedItem.value.title ?? ''
        ..yearOfConstruction = yearOfConstructionTFM.text
        ..accessibility = accessibilityTFM.text
        ..culturalAndGenderAppropriateness =
            culturalAndGenderAppropriatenessMSC.allSelectedItemTitles
        ..toiletFacilityWasAffectedByTheFloods =
            toiletFacilityWasAffectedByTheFloodsDDC.selectedItem.value.title ??
                ''
        ..functionalHandWashingAccess =
            functionalHandWashingAccessMSC.allSelectedItemTitles
        ..soapAvailable = soapAvailableMSC.allSelectedItemTitles;


      if (waterStatusDDC.selectedItem.value.id == '3') {
        sanitationModel.nonFunctional = nonFunctionalTFM.text;
      }

    sanitationModel.hasPitLatrinesOrSepticTanksBeenEmptied = hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value.title ?? '';

    if (hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value.title ==
              'Yes, every time it is needed' ||
          hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value.title ==
              'Yes, but not always on time') {
        sanitationModel.pitOrSepticEmptyingInfo =
            pitOrSepticEmptyingInfoDDC.selectedItem.value.title ?? '';

        if (pitOrSepticEmptyingInfoDDC.selectedItem.value.title == 'Removed by service provider') {
          sanitationModel
            ..emptiedToTreatmentPlant =
                emptiedToTreatmentPlantMSC.allSelectedItemTitles
            ..buriedInCoveredPit = buriedInCoveredPitMSC.allSelectedItemTitles;
        } else if (pitOrSepticEmptyingInfoDDC.selectedItem.value.title == 'Emptied by the household') {
          sanitationModel
            ..buriedInCoveredPitByHH =
                buriedInCoveredPitByHHMSC.allSelectedItemTitles
            ..disposedInOpenOrUncoveredArea =
                disposedInOpenOrUncoveredAreaMSC.allSelectedItemTitles;
        } else if (sanitationModel.pitOrSepticEmptyingInfo == 'Others' ) {
          sanitationModel.other = pitOrSepticEmptyingInfoDDC.otherTFController.text;
        }
      }
      Log.debug('${sanitationModel.toJson()}', tag: 'WASH_SANITATION_MODEL');
      sanitationModel.id = await saveToLocalDB(washId, sanitationModel);
      return sanitationModel;
    }

    return WashSanitationModel();
  }

  bool validateHouseholdSection() {
    bool isValid = true;

    isValid &= surveyNumberTFM.validate();
    isValid &= typeOfToiletFacilityDDC.validate();
    isValid &= waterStatusDDC.validate();
    if (waterStatusDDC.selectedItem.value != null && waterStatusDDC.selectedItem.value.id == '3') {
      isValid &= nonFunctionalTFM.validate();
    }
    isValid &= numberOfHHsServedByTheToiletFacilityTFM.validate();
    isValid &= ownershipDDC.validate();
    isValid &= yearOfConstructionTFM.validate();
    isValid &= accessibilityTFM.validate();
    isValid &= culturalAndGenderAppropriatenessMSC.validate();
    isValid &= hasPitLatrinesOrSepticTanksBeenEmptiedDDC.validate();
    if (hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value != null &&
        (hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value.title ==
                'Yes, every time it is needed' ||
            hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value.title ==
                'Yes, but not always on time')) {
      isValid &= pitOrSepticEmptyingInfoDDC.validate();

      if (pitOrSepticEmptyingInfoDDC.selectedItem.value != null) {
        if (pitOrSepticEmptyingInfoDDC.selectedItem.value.title == 'Removed by service provider') {
          isValid &= emptiedToTreatmentPlantMSC.validate();
          isValid &= buriedInCoveredPitMSC.validate();
        } else if (pitOrSepticEmptyingInfoDDC.selectedItem.value.title == 'Emptied by the household') {
          isValid &= buriedInCoveredPitByHHMSC.validate();
          isValid &= disposedInOpenOrUncoveredAreaMSC.validate();
        }
      }
    }
    isValid &= toiletFacilityWasAffectedByTheFloodsDDC.validate();
    isValid &= functionalHandWashingAccessMSC.validate();
    isValid &= soapAvailableMSC.validate();

    return isValid;
  }

  void populateInfoData(WashSanitationModel sanitModel) async {
    sanitationModel = sanitModel;

    surveyNumberTFM.controller.text = sanitationModel.number;
    typeOfToiletFacilityDDC.selectedItem.value = typeOfToiletFacilityDDC.items
        .firstWhereOrNull(
            (e) => e.title == sanitationModel.typeOfToiletFacility);
    waterStatusDDC.selectedItem.value = waterStatusDDC.items
        .firstWhereOrNull((e) => e.title == sanitationModel.waterStatus);
    nonFunctionalTFM.controller.text = sanitationModel.nonFunctional;
    numberOfHHsServedByTheToiletFacilityTFM.controller.text =
        sanitationModel.numberOfHHsServedByTheToiletFacility;
    ownershipDDC.selectedItem.value = ownershipDDC.items
        .firstWhereOrNull((e) => e.title == sanitationModel.ownership);
    yearOfConstructionTFM.controller.text = sanitationModel.yearOfConstruction;
    accessibilityTFM.controller.text = sanitationModel.accessibility;
    culturalAndGenderAppropriatenessMSC.selectItemsFromTitles(
        sanitationModel.culturalAndGenderAppropriateness);
    hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value =
        hasPitLatrinesOrSepticTanksBeenEmptiedDDC.items.firstWhereOrNull((e) =>
            e.title == sanitationModel.hasPitLatrinesOrSepticTanksBeenEmptied);

    if (hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value?.title ==
            'Yes, every time it is needed' ||
        hasPitLatrinesOrSepticTanksBeenEmptiedDDC.selectedItem.value?.title ==
            'Yes, but not always on time') {
      pitOrSepticEmptyingInfoDDC.selectedItem.value =
          pitOrSepticEmptyingInfoDDC.items.firstWhereOrNull(
              (e) => e.title == sanitationModel.pitOrSepticEmptyingInfo);

      if (pitOrSepticEmptyingInfoDDC.selectedItem.value?.title == 'Removed by service provider') {
        emptiedToTreatmentPlantMSC
            .selectItemsFromIds(sanitationModel.emptiedToTreatmentPlant);
        buriedInCoveredPitMSC
            .selectItemsFromIds(sanitationModel.buriedInCoveredPit);
      } else if (pitOrSepticEmptyingInfoDDC.selectedItem.value?.title == 'Emptied by the household') {
        buriedInCoveredPitByHHMSC
            .selectItemsFromIds(sanitationModel.buriedInCoveredPitByHH);
        disposedInOpenOrUncoveredAreaMSC
            .selectItemsFromIds(sanitationModel.disposedInOpenOrUncoveredArea);
      } else if (pitOrSepticEmptyingInfoDDC.isOtherSpecifySelected ) {
        pitOrSepticEmptyingInfoDDC.otherTFController.controller.text = sanitationModel.other;
      }
    }

    toiletFacilityWasAffectedByTheFloodsDDC.selectedItem.value =
        toiletFacilityWasAffectedByTheFloodsDDC.items.firstWhereOrNull((e) =>
            e.title == sanitationModel.toiletFacilityWasAffectedByTheFloods);
    functionalHandWashingAccessMSC
        .selectItemsFromTitles(sanitationModel.functionalHandWashingAccess);
    soapAvailableMSC.selectItemsFromTitles(sanitationModel.soapAvailable);
  }

  Future<int> saveToLocalDB(
      int washId, WashSanitationModel washSanitationModel) async {
    int washSanitationId = await WashSanitationFloorService()
        .saveOrUpdateWashSanitationWater(
            washSanitationModel: washSanitationModel);
    return washSanitationId;
  }

  void removeFocus() {
    surveyNumberTFM.removeFocus;
    nonFunctionalTFM.removeFocus;
    numberOfHHsServedByTheToiletFacilityTFM.removeFocus;
    yearOfConstructionTFM.removeFocus;
    accessibilityTFM.removeFocus;
    pitOrSepticEmptyingInfoDDC.otherTFController.removeFocus;
  }
}
