/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import 'package:rsu_mobile/utils/log.dart';
import 'package:rsu_mobile/utils/text_filter.dart';

import '../../../local_db/services/wash/wash_water_floor_service.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/dummy_data.dart';
import '../../widgets/multi_selection_checkbox_controller.dart';

class WashWaterSectionController {
  final TextFieldManager surveyNumberTFM =
      TextFieldManager('Number', filter: TextFilter.number);
  WashWaterModel waterModel = WashWaterModel();
  final DropdownController typeOfWaterSourceDDC = DropdownController(
      title: 'Type of Water Source',
      items: RxList(DummyData.getTypeOfWaterSources));
  final DropdownController useDDC =
      DropdownController(title: 'Use', items: RxList(DummyData.getUse));
  final DropdownController waterStatusDDC = DropdownController(
    title: 'Water Status',
    items: RxList(DummyData.getWaterStatus),
  );
  final MultiSelectionCheckboxController useForIrrigationMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Use for Irrigation?',
          maxSelection: 1);
  final TextFieldManager nonFunctionalTFM = TextFieldManager(
      'Non-functional since (days)',
      filter: TextFilter.number,
      length: 3,
      maxNumber: 365,
      minNumber: 1);
  final TextFieldManager waterUsedPerHourTFM = TextFieldManager(
      'Water Used (hours per day)',
      filter: TextFilter.number,
      maxNumber: 24,
      minNumber: 1,
      length: 2);
  final DropdownController reliabilityOfWaterSourceDDC = DropdownController(
      title: 'Reliability of water source',
      items: RxList(DummyData.getReliabilityOfWaterSource));
  final TextFieldManager numberOfHHsServedByTheWaterSourceTFM =
      TextFieldManager('Number of HHs served by the water source',
          filter: TextFilter.number);
  final DropdownController ownershipDDC = DropdownController(
      title: 'Ownership', items: RxList(DummyData.getOwnership));
  final TextFieldManager yearOfInstallationTFM =
      TextFieldManager('Year of installation', filter: TextFilter.number);
  final TextFieldManager accessibilityTFM = TextFieldManager('Accessibility',
      filter: TextFilter.number, minNumber: 1);
  final DropdownController waterQualityMonitoringDDC = DropdownController(
      title: 'Water quality monitoring',
      items: RxList(DummyData.getWaterQualityMonitoring));
  final DropdownController waterQualityDDC = DropdownController(
      title: 'Water quality', items: RxList(DummyData.getWaterQuality));
  final DropdownController operationAndMaintenanceDDC = DropdownController(
      title: 'Operation and Maintenance',
      items: RxList(DummyData.getOperationAndMaintenance));
  final TextFieldManager numberOfPeopleTFM =
      TextFieldManager('Number of People', filter: TextFilter.number);
  final TextFieldManager rolesOfPeopleTFM =
      TextFieldManager('Roles of People ', filter: TextFilter.name);
  final TextFieldManager totalYearlyExpenditureTFM = TextFieldManager(
      'Total Yearly Expenditure (PKR)',
      filter: TextFilter.number);
  final TextFieldManager maintenanceFrequencyTFM =
      TextFieldManager('Maintenance Frequency', filter: TextFilter.name);
  final MultiSelectionCheckboxController waterFeesMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Water Fees?',
          maxSelection: 1);
  final TextFieldManager waterAmountTFM = TextFieldManager(
      'How much and how often PKR/(HH month) (change the unit according to the payment)',
      filter: TextFilter.number,
      minNumber: 1);
  final TextFieldManager waterPercentageTFM = TextFieldManager(
      'What is percentage of HH paying',
      filter: TextFilter.number,
      maxNumber: 100,
      minNumber: 1,
      length: 3);
  final DropdownController affectedPastFloodsDDC = DropdownController(
      title: 'The water source was affected by the past floods',
      items: RxList(DummyData.getAffectedPastFloods));
  final MultiSelectionCheckboxController otherSourceOfWaterMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Other Source of Water Use?',
          maxSelection: 1);
  final TextFieldManager otherSourceSpecifyTFM =
      TextFieldManager('Other Source Specify', filter: TextFilter.name);
  final TextFieldManager otherSourceFunctionalityTFM =
      TextFieldManager('Other Source Functionality', filter: TextFilter.name);
  final TextFieldManager otherSourcePeopleTFM =
      TextFieldManager('Other Source People', filter: TextFilter.name);
  final MultiSelectionCheckboxController pitsOfWaterMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Pits for Rain Water?',
          maxSelection: 1);
  final MultiSelectionCheckboxController waterborneDiseaseMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getYesNoChoices),
          selectedItems: RxList(),
          title: 'Any estimate of waterborne disease?',
          maxSelection: 1);
  final TextFieldManager disposalOfLatrineTFM =
      TextFieldManager('Disposal of Latrine', filter: TextFilter.name);
  final MultiSelectionCheckboxController septicTanksMSC =
      MultiSelectionCheckboxController(
          items: RxList(DummyData.getSepticTanks),
          selectedItems: RxList(),
          title: 'Septic Tanks',
          maxSelection: 4);

  Future<WashWaterModel> onSubmitPressed({required int washId}) async {
    removeFocus();

    if (validateHouseholdSection()) {
      waterModel
        ..washId = washId
        ..number = surveyNumberTFM.text
        ..typeOfWaterSource = typeOfWaterSourceDDC.selectedItem.value?.title ?? ''
        ..use = useDDC.selectedItem.value?.title ?? ''
        ..waterStatus = waterStatusDDC.selectedItem.value?.title ?? ''
        ..useForIrrigation = useForIrrigationMSC.allSelectedItemTitles
        ..reliabilityOfWaterSource = reliabilityOfWaterSourceDDC.selectedItem.value?.title ?? ''
        ..numberOfHHsServedByWaterSource = numberOfHHsServedByTheWaterSourceTFM.text
        ..ownership = ownershipDDC.selectedItem.value?.title ?? ''
        ..yearOfInstallation = yearOfInstallationTFM.text
        ..accessibility = accessibilityTFM.text
        ..waterQualityMonitoring = waterQualityMonitoringDDC.selectedItem.value?.title ?? ''
        ..waterQuality = waterQualityDDC.selectedItem.value?.title ?? ''
        ..operationAndMaintenance = operationAndMaintenanceDDC.selectedItem.value?.title ?? ''
        ..maintenanceFrequency = maintenanceFrequencyTFM.text
        ..otherSourceOfWater = otherSourceOfWaterMSC.allSelectedItemTitles;
      if (waterStatusDDC.selectedItem.value?.id == '3') {
        waterModel.nonFunctional = nonFunctionalTFM.text;
      } else if (waterStatusDDC.selectedItem.value?.id ==
              '1' ||
          waterStatusDDC.selectedItem.value?.id == '2') {
        waterModel.waterUsedPerHour = waterUsedPerHourTFM.text;
      }
      if (operationAndMaintenanceDDC.selectedItem.value?.id == '1') {
        waterModel
          ..numberOfPeople = numberOfPeopleTFM.text
          ..rolesOfPeople = rolesOfPeopleTFM.text
          ..totalYearlyExpenditure = totalYearlyExpenditureTFM.text;
      }
      if (waterFeesMSC.selectedItems.isNotEmpty) {
        waterModel
          ..waterFees = waterFeesMSC.allSelectedItemTitles
          ..waterAmount = waterAmountTFM.text
          ..waterPercentage = waterPercentageTFM.text;
      }
      if (otherSourceOfWaterMSC.selectedItems.isNotEmpty &&
          otherSourceOfWaterMSC.selectedItems.first.title == 'Yes') {
        waterModel
          ..otherSourceSpecify = otherSourceSpecifyTFM.text
          ..otherSourceFunctionality = otherSourceFunctionalityTFM.text
          ..otherSourcePeople = otherSourcePeopleTFM.text;
      }
      waterModel
        ..affectedPastFloods = affectedPastFloodsDDC.selectedItem.value?.title ?? ''
        ..pitsOfWater = pitsOfWaterMSC.allSelectedItemTitles
        ..waterborneDisease = waterborneDiseaseMSC.allSelectedItemTitles
        ..disposalOfLatrine = disposalOfLatrineTFM.text
        ..septicTanks = septicTanksMSC.allSelectedItemTitles;

      waterModel.id = await saveToLocalDB(washId, waterModel);


      return waterModel;
    }

    return WashWaterModel();
  }

  bool validateHouseholdSection() {
    bool isValid = true;

    isValid &= surveyNumberTFM.validate();
    isValid &= typeOfWaterSourceDDC.validate();
    isValid &= useDDC.validate();
    isValid &= waterStatusDDC.validate();
    if (waterStatusDDC.selectedItem.value != null &&
        (waterStatusDDC.selectedItem.value.id == '1' ||
            waterStatusDDC.selectedItem.value.id == '2')) {
      isValid &= waterUsedPerHourTFM.validate();
    }
    if (waterStatusDDC.selectedItem.value != null &&
        waterStatusDDC.selectedItem.value.id == '3') {
      isValid &= nonFunctionalTFM.validate();
    }
    isValid &= useForIrrigationMSC.validate();
    isValid &= reliabilityOfWaterSourceDDC.validate();
    isValid &= numberOfHHsServedByTheWaterSourceTFM.validate();
    isValid &= ownershipDDC.validate();
    isValid &= yearOfInstallationTFM.validate();
    isValid &= accessibilityTFM.validate();
    isValid &= waterQualityMonitoringDDC.validate();
    isValid &= waterQualityDDC.validate();
    isValid &= operationAndMaintenanceDDC.validate();
    if (operationAndMaintenanceDDC.selectedItem.value != null &&
        operationAndMaintenanceDDC.selectedItem.value.id == '1') {
      isValid &= numberOfPeopleTFM.validate();
      isValid &= rolesOfPeopleTFM.validate();
      isValid &= totalYearlyExpenditureTFM.validate();
    }
    isValid &= maintenanceFrequencyTFM.validate();
    isValid &= waterFeesMSC.validate();
    if (waterFeesMSC.selectedItems.isNotEmpty &&
        waterFeesMSC.selectedItems.first.title == "Yes") {
      isValid &= waterAmountTFM.validate();
      isValid &= waterPercentageTFM.validate();
    }
    isValid &= affectedPastFloodsDDC.validate();
    isValid &= otherSourceOfWaterMSC.validate();
    if (otherSourceOfWaterMSC.selectedItems.isNotEmpty &&
        otherSourceOfWaterMSC.selectedItems.first.title == "Yes") {
      isValid &= otherSourceSpecifyTFM.validate();
      isValid &= otherSourceFunctionalityTFM.validate();
      isValid &= otherSourcePeopleTFM.validate();
    }
    isValid &= pitsOfWaterMSC.validate();
    isValid &= waterborneDiseaseMSC.validate();
    isValid &= disposalOfLatrineTFM.validate();
    isValid &= septicTanksMSC.validate();

    return isValid;
  }

  void populateInfoData(WashWaterModel wModel) async {
    waterModel = wModel;

    surveyNumberTFM.controller.text = waterModel.number;
    typeOfWaterSourceDDC.selectedItem.value = typeOfWaterSourceDDC.items.firstWhereOrNull((e) => e.title == waterModel.typeOfWaterSource);
    useDDC.selectedItem.value = useDDC.items.firstWhereOrNull((e) => e.title == waterModel.use);
    waterStatusDDC.selectedItem.value = waterStatusDDC.items.firstWhereOrNull((e) => e.title == waterModel.waterStatus);
    useForIrrigationMSC.selectItemsFromTitles(waterModel.useForIrrigation);
    if (waterStatusDDC.selectedItem.value != null &&
        waterStatusDDC.selectedItem.value.id == '3') {
      nonFunctionalTFM.controller.text = waterModel.nonFunctional;
    } else if (waterStatusDDC.selectedItem.value != null &&
        (waterStatusDDC.selectedItem.value.id == '1' || waterStatusDDC.selectedItem.value.id == '2')) {
      waterUsedPerHourTFM.controller.text = waterModel.waterUsedPerHour;
    }
    reliabilityOfWaterSourceDDC.selectedItem.value = reliabilityOfWaterSourceDDC.items.firstWhereOrNull((e) => e.title == waterModel.reliabilityOfWaterSource);
    numberOfHHsServedByTheWaterSourceTFM.controller.text = waterModel.numberOfHHsServedByWaterSource;
    ownershipDDC.selectedItem.value = ownershipDDC.items.firstWhereOrNull((e) => e.title == waterModel.ownership);
    yearOfInstallationTFM.controller.text = waterModel.yearOfInstallation;
    accessibilityTFM.controller.text = waterModel.accessibility;
    waterQualityMonitoringDDC.selectedItem.value = waterQualityMonitoringDDC.items.firstWhereOrNull((e) => e.title == waterModel.waterQualityMonitoring);
    waterQualityDDC.selectedItem.value = waterQualityDDC.items.firstWhereOrNull((e) => e.title == waterModel.waterQuality);
    operationAndMaintenanceDDC.selectedItem.value = operationAndMaintenanceDDC.items.firstWhereOrNull((e) => e.title == waterModel.operationAndMaintenance);
    if (operationAndMaintenanceDDC.selectedItem.value != null &&
        operationAndMaintenanceDDC.selectedItem.value.id == '1') {
      numberOfPeopleTFM.controller.text = waterModel.numberOfPeople;
      rolesOfPeopleTFM.controller.text = waterModel.rolesOfPeople;
      totalYearlyExpenditureTFM.controller.text = waterModel.totalYearlyExpenditure;
    }
    maintenanceFrequencyTFM.controller.text = waterModel.maintenanceFrequency;
    waterFeesMSC.selectItemsFromTitles(waterModel.waterFees);
    if (waterFeesMSC.selectedItems.isNotEmpty && waterFeesMSC.selectedItems.first.title == 'Yes') {
      waterAmountTFM.controller.text = waterModel.waterAmount;
      waterPercentageTFM.controller.text = waterModel.waterPercentage;
    }
    affectedPastFloodsDDC.selectedItem.value = affectedPastFloodsDDC.items.firstWhereOrNull((e) => e.title == waterModel.affectedPastFloods);
    otherSourceOfWaterMSC.selectItemsFromTitles(waterModel.otherSourceOfWater);
    if (otherSourceOfWaterMSC.selectedItems.isNotEmpty &&
        otherSourceOfWaterMSC.selectedItems.first.title == 'Yes') {
      otherSourceSpecifyTFM.controller.text = waterModel.otherSourceSpecify;
      otherSourceFunctionalityTFM.controller.text = waterModel.otherSourceFunctionality;
      otherSourcePeopleTFM.controller.text = waterModel.otherSourcePeople;
    }
    pitsOfWaterMSC.selectItemsFromTitles(waterModel.pitsOfWater);
    waterborneDiseaseMSC.selectItemsFromTitles(waterModel.waterborneDisease);
    disposalOfLatrineTFM.controller.text = waterModel.disposalOfLatrine;
    septicTanksMSC.selectItemsFromTitles(waterModel.septicTanks);
  }

  Future<int> saveToLocalDB(int washId, WashWaterModel washWaterModel) async {
    int washWaterId = await WashWaterFloorService()
        .saveOrUpdateWashWater(washWater: washWaterModel);
Log.debug('wash water id:  $washWaterId', tag: 'wash water id');    return washWaterId;
  }

  void removeFocus() {
    surveyNumberTFM.removeFocus;
    nonFunctionalTFM.removeFocus;
    waterUsedPerHourTFM.removeFocus;
    numberOfHHsServedByTheWaterSourceTFM.removeFocus;
    yearOfInstallationTFM.removeFocus;
    accessibilityTFM.removeFocus;
    numberOfPeopleTFM.removeFocus;
    rolesOfPeopleTFM.removeFocus;
    totalYearlyExpenditureTFM.removeFocus;
    maintenanceFrequencyTFM.removeFocus;
    waterAmountTFM.removeFocus;
    waterPercentageTFM.removeFocus;
    otherSourceSpecifyTFM.removeFocus;
    otherSourceFunctionalityTFM.removeFocus;
    otherSourcePeopleTFM.removeFocus;
    disposalOfLatrineTFM.removeFocus;
  }
}
