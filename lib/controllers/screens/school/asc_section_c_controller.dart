import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import '../../../local_db/services/school/asc_section_c_floor_service.dart';
import '../../../models/asc_form/asc_section_c_model.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/dummy_data.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/text_field_manager.dart';

class AscSectionCController{

  final AscSectionCFloorService _ascSectionCFloorService = AscSectionCFloorService();
  AscSectionCModel ascSectionCModel = AscSectionCModel();

  final DropdownController electricityAvailableDDC = DropdownController(
    title: 'Electricity Available?',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController electricitySourceDDC = DropdownController(
    title: 'a(i).Please mention the source of Electricity connection',
    items: RxList(DummyData.getElectricitySourceItems),
  );

  final DropdownController meterDetailsDDC = DropdownController(
    title: 'a(ii). If the source KE/HESCO/SEPCO',
    items: RxList(DummyData.getMeterDetails),
  );

  final DropdownController statusOfElectrificationDDC = DropdownController(
    title: 'a(v). Status of Electrification within School',
    items: RxList(DummyData.statusOfElectrificationDetails),
  );

  final DropdownController reasonForNoElectricConnectionDDC = DropdownController(
    title: 'a(iv). If No connection, mention the reason',
    items: RxList(DummyData.reasonForNoElectricConnectionItems),
  );

  final TextFieldManager noOfSolarPlates = TextFieldManager(
      'a(iii). If the source solar system, No. of plates',
      filter: TextFilter.number, length: 2);

  final DropdownController boundaryWallAvailableDDC = DropdownController(
    title: 'Boundary Wall Available?',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController heightOfBoundaryWallAvailableDDC = DropdownController(
    title: 'Boundary Wall Available?',
    items: RxList(DummyData.heightOfBoundaryWallDetails),
  );

  final DropdownController conditionOfBoundaryWallDDC = DropdownController(
    title: 'b(ii). Condition of Boundary Wall',
    items: RxList(DummyData.conditionOfBoundaryWallDetails),
  );

  final DropdownController waterAvailableDDC = DropdownController(
    title: 'Water Available?',
    items: RxList(DummyData.getYesNoChoices),
  );

  final MultiSelectionCheckboxController drinkingWaterSourceMSC = MultiSelectionCheckboxController(
    title: 'Please mention the source of Drinking Water',
    items: RxList(DummyData.waterDrinkingSourceDetails),
    selectedItems: RxList(),
  );

  final DropdownController drinkingWaterProvisionModeDDC = DropdownController(
      title: 'Mode of provision of Drinking Water',
      items: RxList(DummyData.drinkingWaterProvisionModeDetails)
  );

  final DropdownController studentToiletFacilityDDC = DropdownController(
    title: 'Toilet facility for Student',
    items: RxList(DummyData.getYesNoChoices),
    mandatory: false
  );

  final DropdownController staffToiletFacilityDDC = DropdownController(
    title: 'Toilet facility for Staff',
    items: RxList(DummyData.getYesNoChoices),
      mandatory: false
  );

  final MultiSelectionCheckboxController functionalToiletConditionMSC = MultiSelectionCheckboxController(
    title: 'If functional Toilet, select the Condition',
    items: RxList(DummyData.functionalToiletConditionItems),
    selectedItems: RxList(),
  );

  final MultiSelectionCheckboxController nonFunctionalToiletReasonsMSC = MultiSelectionCheckboxController(
    title: 'If non-functional Toilet, select the reasons',
    items: RxList(DummyData.nonFunctionalToiletReasonsItems),
    selectedItems: RxList(),
  );

  final DropdownController rampAvailableDDC = DropdownController(
    title: 'Is ramp available in the School for special children?',
    items: RxList(DummyData.getYesNoChoices),
      mandatory: false
  );

  final DropdownController handWashFacilityDDC = DropdownController(
    title: 'Hand Wash Facility',
    items: RxList(DummyData.getYesNoChoices),
      mandatory: false
  );

  // Lab Facilities
  final MultiSelectionCheckboxController computerLabAttendantAvailableMSC = MultiSelectionCheckboxController(
    title: 'Is computer Lab Attendant Available',
    items: RxList(DummyData.getYesNoChoices),
      maxSelection: 1,
      selectedItems: RxList(),
      mandatory: false);

  final MultiSelectionCheckboxController chemistryLabAttendantAvailableMSC = MultiSelectionCheckboxController(
    title: 'Is chemistry Lab Attendant Available',
    items: RxList(DummyData.getYesNoChoices),
      maxSelection: 1,
      selectedItems: RxList(),
      mandatory: false);

  final MultiSelectionCheckboxController biologyLabAttendantAvailableMSC = MultiSelectionCheckboxController(
    title: 'Is biology Lab Attendant Available',
    items: RxList(DummyData.getYesNoChoices),
      maxSelection: 1,
      selectedItems: RxList(),
      mandatory: false);

  final MultiSelectionCheckboxController scienceLabAttendantAvailableMSC = MultiSelectionCheckboxController(
    title: 'Is science Lab Attendant Available',
    items: RxList(DummyData.getYesNoChoices),
      maxSelection: 1,
      selectedItems: RxList(),
      mandatory: false);

  final MultiSelectionCheckboxController physicsLabAttendantAvailableMSC = MultiSelectionCheckboxController(
    title: 'Is physics Lab Attendant Available',
    items: RxList(DummyData.getYesNoChoices),
      maxSelection: 1,
      selectedItems: RxList(),
      mandatory: false);

  final MultiSelectionCheckboxController homeEconomicsLabAttendantAvailableMSC = MultiSelectionCheckboxController(
    title: 'Is HomeEconomics Lab Attendant Available',
    items: RxList(DummyData.getYesNoChoices),
      maxSelection: 1,
      selectedItems: RxList(),
      mandatory: false);

  final DropdownController computerLabAvailableDDC = DropdownController(
    title: 'Computer Lab', items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false)..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController chemistryLabAvailableDDC = DropdownController(
    title: 'Chemistry Lab',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController biologyLabAvailableDDC = DropdownController(
    title: 'Biology Lab',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController scienceLabAvailableDDC = DropdownController(
    title: 'Science Lab',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController physicsLabAvailableDDC = DropdownController(
    title: 'Physics Lab',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController homeEconomicsLabAvailableDDC = DropdownController(
    title: 'Home Economics Lab',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController ictFacilityAvailableDDC = DropdownController(
    title: 'Does the school has ICT facility available?',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController digitalFacilityForOnlineTeachingDDC = DropdownController(
    title: 'Does the school has the digital facility for online teaching available?',
    items: RxList(DummyData.getYesNoChoices),
  );

  // Other Facilities
  final DropdownController medicalFirstAidBoxDDC = DropdownController(
    title: 'Medical / First Aid Box',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController playGroundDDC = DropdownController(
    title: 'Play Ground',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController libraryDDC = DropdownController(
    title: 'Library',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController sportsEquipmentDDC = DropdownController(
    title: 'Sports Equipment',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController treePlantationDDC = DropdownController(
    title: 'Tree / Plantation within School',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController internetConnectionDDC = DropdownController(
    title: 'Internet Connection',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final MultiSelectionCheckboxController mobileServiceAvailableMSC = MultiSelectionCheckboxController(
      title: 'Which mobile service is available in area?',
      items: RxList(DummyData.getMobileServices),
      selectedItems: RxList(),
      mandatory: false
  );

  final DropdownController hostelDDC = DropdownController(
    title: 'Hostel',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController canteenDDC = DropdownController(
    title: 'Canteen',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final DropdownController auditoriumDDC = DropdownController(
    title: 'Auditorium / Multipurpose',
    items: RxList(DummyData.getAvailableNotAvailable),
      mandatory: false
  )..selectedItem.value=ItemModel('01', 'Not Available');

  final TextFieldManager noOfHostelRoomsTFM = TextFieldManager(
    'No. of Hostel Rooms',
    filter: TextFilter.number,
  );

  final DropdownController canteenAdministratedByDDC = DropdownController(
    title: 'Administrated by',
    items: RxList(DummyData.getCanteenAdministrationOptions),
  );

  final DropdownController auditoriumScreenSoundSystemDDC = DropdownController(
    title: 'Screen & Sound System availability',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController toiletLockSystemAvailableDDC = DropdownController(
    title: 'Availability of proper lock system for Toilet Doors',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController specialNeedsToiletAvailableDDC = DropdownController(
    title: 'Do the school has toilet facility available for children having special needs',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController studentsCanLockToiletDDC = DropdownController(
    title: 'Are the Students able to lock the door from inside?',
    items: RxList(DummyData.getYesNoChoices),
  );

  final DropdownController soapAvailableAtHandWashDDC = DropdownController(
    title: 'Availability of Soap at Hand Wash',
    items: RxList(DummyData.getYesNoChoices),
  );

  final TextFieldManager functionalStudentToiletsTFM = TextFieldManager(
    'Total no. of Functional Student Toilets',
    filter: TextFilter.number,
  );

  final TextFieldManager nonFunctionalStudentToiletsTFM = TextFieldManager(
    'Total no. of Non Functional Student Toilets',
    filter: TextFilter.number,
  );

  final TextFieldManager functionalStaffToiletsTFM = TextFieldManager(
    'Total no. of Functional Staff Toilets',
    filter: TextFilter.number,
  );

  final TextFieldManager nonFunctionalStaffToiletsTFM = TextFieldManager(
    'Total no. of Non Functional Staff Toilets',
    filter: TextFilter.number,
  );

  final MultiSelectionCheckboxController firstAidItemsAvailableMSC = MultiSelectionCheckboxController(
    title: 'Which items are available in First Aid Box?',
    items: RxList(DummyData.firstAidItemsDetails),
    selectedItems: RxList(),mandatory: false
  );

  final TextFieldManager libraryBooksCountTFM = TextFieldManager(
    'No. of Books in Library',
    filter: TextFilter.number
  );

  final MultiSelectionCheckboxController sportsEquipmentAvailableMSC = MultiSelectionCheckboxController(
    title: 'Available Sports Equipment',
    items: RxList(DummyData.sportsEquipmentDetails),
    selectedItems: RxList(),mandatory: false
  );

  final TextFieldManager treePlantationCountTFM = TextFieldManager(
    'No. of Trees/Plants',
    filter: TextFilter.number
  );

  final TextFieldManager playGroundAreaTFM = TextFieldManager(
    'Play Ground Area in ft',
    filter: TextFilter.number,mandatory: false
  );

  final MultiSelectionCheckboxController internetConnectionTypeMSC = MultiSelectionCheckboxController(
    title: 'Which internet connection type',
    items: RxList(DummyData.internetConnectionDetails),
    selectedItems: RxList(),mandatory: false,
  );

  final MultiSelectionCheckboxController internetSignalCoverageMSC = MultiSelectionCheckboxController(
    title: 'Internet signal coverage(if available)',
    items: RxList(DummyData.internetSignalCoverageOptions),
    selectedItems: RxList(),mandatory: false,
  );

  // Facility Counts TextField Managers - Working
  final Map<String, Rx<TextFieldManager>> facilityCountWorkingTFMs = {
    'blackboards': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'white_boards': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'smart_board': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'notice_board': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'student_chairs_single_desk': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'two_seater_student_desk': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'three_seater_student_desk': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'student_benches': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'teacher_chairs': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'teacher_tables': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'almirahs': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'computers_for_lab': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'computers_for_office': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'tablet_smart_phone': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'laptop_chromebook': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'fire_extinguisher': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'scanner': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'printer': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'multi_media_projector': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'led_tv_for_student': TextFieldManager('Working', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
  };

  // Facility Counts TextField Managers - Repairable
  final Map<String, Rx<TextFieldManager>> facilityCountRepairableTFMs = {
    'blackboards': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'white_boards': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'smart_board': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'notice_board': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'student_chairs_single_desk': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'two_seater_student_desk': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'three_seater_student_desk': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'student_benches': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'teacher_chairs': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'teacher_tables': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'almirahs': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'computers_for_lab': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'computers_for_office': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'tablet_smart_phone': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'laptop_chromebook': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'fire_extinguisher': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'scanner': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'printer': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'multi_media_projector': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
    'led_tv_for_student': TextFieldManager('Repairable', filter: TextFilter.number, mandatory: false,length: 2,maxNumber: 50).obs,
  };
  // Facility Counts TextField Managers - Total
  final Map<String, Rx<TextFieldManager>> facilityCountTotalTFMs = {
    'blackboards': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'white_boards': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'smart_board': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'notice_board': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'student_chairs_single_desk': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'two_seater_student_desk': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'three_seater_student_desk': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'student_benches': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'teacher_chairs': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'teacher_tables': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'almirahs': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'computers_for_lab': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'computers_for_office': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'tablet_smart_phone': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'laptop_chromebook': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'fire_extinguisher': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'scanner': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'printer': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'multi_media_projector': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
    'led_tv_for_student': TextFieldManager('Total', filter: TextFilter.number, mandatory: false, ).obs,
  };

  Future<AscSectionCModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateCFSection()) {
      ascSectionCModel
        ..ascId = ascId
        ..electricityAvailable = electricityAvailableDDC.selectedItem.value?.title ?? ''
        ..reasonForNoElectricity = reasonForNoElectricConnectionDDC.selectedItem.value?.title ?? ''
        ..statusOfElectrification = statusOfElectrificationDDC.selectedItem.value?.title ?? ''

        ..drinkingWaterSource = drinkingWaterSourceMSC.allSelectedItemTitles
        ..drinkingWaterProvisionMode = drinkingWaterProvisionModeDDC.selectedItem.value?.title ?? ''
        ..toiletLockSystemAvailable = toiletLockSystemAvailableDDC.selectedItem.value?.title ?? ''
        ..specialNeedsToiletAvailable = specialNeedsToiletAvailableDDC.selectedItem.value?.title ?? ''
        ..studentsCanLockToilet = studentsCanLockToiletDDC.selectedItem.value?.title ?? ''
        ..soapAvailableAtHandWash = soapAvailableAtHandWashDDC.selectedItem.value?.title ?? ''
        ..functionalStudentToilets = int.tryParse(functionalStudentToiletsTFM.controller.text) ?? 0
        ..nonFunctionalStudentToilets = int.tryParse(nonFunctionalStudentToiletsTFM.controller.text) ?? 0
        ..functionalStaffToilets = int.tryParse(functionalStaffToiletsTFM.controller.text) ?? 0
        ..nonFunctionalStaffToilets = int.tryParse(nonFunctionalStaffToiletsTFM.controller.text) ?? 0
        ..firstAidItemsAvailable = firstAidItemsAvailableMSC.allSelectedItemTitles
        ..libraryBooksCount = int.tryParse(libraryBooksCountTFM.controller.text) ?? 0
        ..sportsEquipmentAvailable = sportsEquipmentAvailableMSC.allSelectedItemTitles
        ..treePlantationCount = int.tryParse(treePlantationCountTFM.controller.text) ?? 0
        ..internetConnectionType = internetConnectionTypeMSC.allSelectedItemTitles

        ..drinkingWaterProvisionMode = waterAvailableDDC.selectedItem.value?.title == "Yes"
            ? drinkingWaterProvisionModeDDC.selectedItem.value?.title ?? ''
            : ''

    ..drinkingWaterSource = waterAvailableDDC.selectedItem.value?.title == "Yes"
    ? drinkingWaterSourceMSC.allSelectedItemTitles
        : ''

    ..functionalStudentToilets = studentToiletFacilityDDC.selectedItem.value?.title == "Yes"
    ? functionalStudentToiletsTFM.controller.text.toInt : 0

    ..nonFunctionalStudentToilets = studentToiletFacilityDDC.selectedItem.value?.title == "Yes"
    ? nonFunctionalStudentToiletsTFM.controller.text.toInt : 0

    ..functionalStaffToilets = staffToiletFacilityDDC.selectedItem.value?.title == "Yes"
    ? functionalStaffToiletsTFM.controller.text.toInt : 0

    ..nonFunctionalStaffToilets = staffToiletFacilityDDC.selectedItem.value?.title == "Yes"
    ? nonFunctionalStaffToiletsTFM.controller.text.toInt : 0

    ..functionalToiletConditions = studentToiletFacilityDDC.selectedItem
        .value?.title == "Yes" &&
        functionalStudentToiletsTFM.controller.text.isNotEmpty &&
        functionalStudentToiletsTFM.controller.text.toInt > 0
        ? functionalToiletConditionMSC.allSelectedItemTitles
        : ''

    ..nonFunctionalToiletReasons = studentToiletFacilityDDC.selectedItem
        .value?.title == "Yes" &&
        nonFunctionalStudentToiletsTFM.controller.text.isNotEmpty &&
        nonFunctionalStudentToiletsTFM.controller.text.toInt > 0
        ? nonFunctionalToiletReasonsMSC.allSelectedItemTitles
        : ''

    ..soapAvailableAtHandWash = handWashFacilityDDC.selectedItem.value?.title == "Yes"
    ? soapAvailableAtHandWashDDC.selectedItem.value?.title ?? ''
        : ''

    ..firstAidItemsAvailable = (medicalFirstAidBoxDDC.selectedItem.value?.title == "Functional" ||
    medicalFirstAidBoxDDC.selectedItem.value?.title == "Non-functional")
    ? firstAidItemsAvailableMSC.allSelectedItemTitles
        : ''

    ..playGroundArea = (playGroundDDC.selectedItem.value?.title == "Functional" ||
    playGroundDDC.selectedItem.value?.title == "Non-functional")
    ? playGroundAreaTFM.controller.text.toInt : 0

    ..libraryBooksCount = (libraryDDC.selectedItem.value?.title == "Functional" ||
    libraryDDC.selectedItem.value?.title == "Non-functional")
    ? libraryBooksCountTFM.controller.text.toInt : 0

    ..sportsEquipmentAvailable = sportsEquipmentDDC.selectedItem.value?.title == "Available"
    ? sportsEquipmentAvailableMSC.allSelectedItemTitles
        : ''

    ..internetConnectionType = (internetConnectionDDC.selectedItem.value?.title == "Functional" ||
    internetConnectionDDC.selectedItem.value?.title == "Non-functional")
    ? internetConnectionTypeMSC.allSelectedItemTitles : ''

    ..internetSignalCoverage = (mobileServiceAvailableMSC.selectedItems !=
        [] && mobileServiceAvailableMSC.selectedItems.any((model) => model
        .title != "No Service"))
        ? internetSignalCoverageMSC.allSelectedItemTitles : ''

    ..electricitySource = electricitySourceDDC.selectedItem.value?.title ?? ''
    ..meterDetails = meterDetailsDDC.selectedItem.value?.title ?? ''
    ..noOfSolarPlates = noOfSolarPlates.text.toInt
    ..boundaryWallAvailable = boundaryWallAvailableDDC.selectedItem.value?.title ?? ''
    ..heightOfBoundaryWall = heightOfBoundaryWallAvailableDDC.selectedItem.value?.title ?? ''
    ..conditionOfBoundaryWall = conditionOfBoundaryWallDDC.selectedItem.value?.title ?? ''
    ..waterAvailable = waterAvailableDDC.selectedItem.value?.title ?? ''
    ..studentToiletFacility = studentToiletFacilityDDC.selectedItem.value?.title ?? ''
    ..staffToiletFacility = staffToiletFacilityDDC.selectedItem.value?.title ?? ''
    ..rampAvailable = rampAvailableDDC.selectedItem.value?.title ?? ''
    ..handWashFacility = handWashFacilityDDC.selectedItem.value?.title ?? ''
    ..computerLabAvailable = computerLabAvailableDDC.selectedItem.value?.title ?? ''
    ..computerLabAttendantAvailable = computerLabAttendantAvailableMSC.allSelectedItemTitles
    ..chemistryLabAvailable = chemistryLabAvailableDDC.selectedItem.value?.title ?? ''
    ..chemistryLabAttendantAvailable = chemistryLabAttendantAvailableMSC.allSelectedItemTitles
    ..biologyLabAvailable = biologyLabAvailableDDC.selectedItem.value?.title ?? ''
    ..biologyLabAttendantAvailable = biologyLabAttendantAvailableMSC.allSelectedItemTitles
    ..scienceLabAvailable = scienceLabAvailableDDC.selectedItem.value?.title ?? ''
    ..scienceLabAttendantAvailable = scienceLabAttendantAvailableMSC.allSelectedItemTitles
    ..physicsLabAvailable = physicsLabAvailableDDC.selectedItem.value?.title ?? ''
    ..physicsLabAttendantAvailable = physicsLabAttendantAvailableMSC.allSelectedItemTitles
    ..homeEconomicsLabAvailable = homeEconomicsLabAvailableDDC.selectedItem.value?.title ?? ''
    ..homeEconomicsLabAttendantAvailable = homeEconomicsLabAttendantAvailableMSC.allSelectedItemTitles
    ..ictFacilityAvailable = ictFacilityAvailableDDC.selectedItem.value?.title ?? ''
    ..digitalFacilityForOnlineTeaching = digitalFacilityForOnlineTeachingDDC.selectedItem.value?.title ?? ''
    ..medicalFirstAidBox = medicalFirstAidBoxDDC.selectedItem.value?.title ?? ''
    ..playGround = playGroundDDC.selectedItem.value?.title ?? ''
    ..library = libraryDDC.selectedItem.value?.title ?? ''
    ..sportsEquipment = sportsEquipmentDDC.selectedItem.value?.title ?? ''
    ..treePlantation = treePlantationDDC.selectedItem.value?.title ?? ''
    ..internetConnection = internetConnectionDDC.selectedItem.value?.title ?? ''
    ..mobileServiceAvailable = mobileServiceAvailableMSC.allSelectedItemTitles
    ..hostel = hostelDDC.selectedItem.value?.title ?? ''
    ..canteen = canteenDDC.selectedItem.value?.title ?? ''
    ..auditorium = auditoriumDDC.selectedItem.value?.title ?? ''
    ..noOfHostelRooms = noOfHostelRoomsTFM.controller.text
    ..canteenAdministratedBy = canteenAdministratedByDDC.selectedItem.value?.title ?? ''
    ..auditoriumScreenSoundSystem = auditoriumScreenSoundSystemDDC.selectedItem.value?.title ?? '';

      // Set working counts
      ascSectionCModel.blackboardsWorking = int.tryParse(facilityCountWorkingTFMs['blackboards']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.whiteBoardsWorking = int.tryParse(facilityCountWorkingTFMs['white_boards']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.smartBoardWorking = int.tryParse(facilityCountWorkingTFMs['smart_board']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.noticeBoardWorking = int.tryParse(facilityCountWorkingTFMs['notice_board']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.studentChairsSingleDeskWorking = int.tryParse(facilityCountWorkingTFMs['student_chairs_single_desk']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.twoSeaterStudentDeskWorking = int.tryParse(facilityCountWorkingTFMs['two_seater_student_desk']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.threeSeaterStudentDeskWorking = int.tryParse(facilityCountWorkingTFMs['three_seater_student_desk']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.studentBenchesWorking = int.tryParse(facilityCountWorkingTFMs['student_benches']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.teacherChairsWorking = int.tryParse(facilityCountWorkingTFMs['teacher_chairs']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.teacherTablesWorking = int.tryParse(facilityCountWorkingTFMs['teacher_tables']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.almirahsWorking = int.tryParse(facilityCountWorkingTFMs['almirahs']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.computersForLabWorking = int.tryParse(facilityCountWorkingTFMs['computers_for_lab']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.computersForOfficeWorking = int.tryParse(facilityCountWorkingTFMs['computers_for_office']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.tabletSmartPhoneWorking = int.tryParse(facilityCountWorkingTFMs['tablet_smart_phone']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.laptopChromebookWorking = int.tryParse(facilityCountWorkingTFMs['laptop_chromebook']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.fireExtinguisherWorking = int.tryParse(facilityCountWorkingTFMs['fire_extinguisher']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.scannerWorking = int.tryParse(facilityCountWorkingTFMs['scanner']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.printerWorking = int.tryParse(facilityCountWorkingTFMs['printer']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.multiMediaProjectorWorking = int.tryParse(facilityCountWorkingTFMs['multi_media_projector']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.ledTvForStudentWorking = int.tryParse(facilityCountWorkingTFMs['led_tv_for_student']?.value.controller.text ?? '0') ?? 0;

      // Set repairable counts
      ascSectionCModel.blackboardsRepairable = int.tryParse(facilityCountRepairableTFMs['blackboards']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.whiteBoardsRepairable = int.tryParse(facilityCountRepairableTFMs['white_boards']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.smartBoardRepairable = int.tryParse(facilityCountRepairableTFMs['smart_board']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.noticeBoardRepairable = int.tryParse(facilityCountRepairableTFMs['notice_board']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.studentChairsSingleDeskRepairable = int.tryParse(facilityCountRepairableTFMs['student_chairs_single_desk']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.twoSeaterStudentDeskRepairable = int.tryParse(facilityCountRepairableTFMs['two_seater_student_desk']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.threeSeaterStudentDeskRepairable = int.tryParse(facilityCountRepairableTFMs['three_seater_student_desk']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.studentBenchesRepairable = int.tryParse(facilityCountRepairableTFMs['student_benches']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.teacherChairsRepairable = int.tryParse(facilityCountRepairableTFMs['teacher_chairs']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.teacherTablesRepairable = int.tryParse(facilityCountRepairableTFMs['teacher_tables']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.almirahsRepairable = int.tryParse(facilityCountRepairableTFMs['almirahs']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.computersForLabRepairable = int.tryParse(facilityCountRepairableTFMs['computers_for_lab']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.computersForOfficeRepairable = int.tryParse(facilityCountRepairableTFMs['computers_for_office']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.tabletSmartPhoneRepairable = int.tryParse(facilityCountRepairableTFMs['tablet_smart_phone']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.laptopChromebookRepairable = int.tryParse(facilityCountRepairableTFMs['laptop_chromebook']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.fireExtinguisherRepairable = int.tryParse(facilityCountRepairableTFMs['fire_extinguisher']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.scannerRepairable = int.tryParse(facilityCountRepairableTFMs['scanner']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.printerRepairable = int.tryParse(facilityCountRepairableTFMs['printer']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.multiMediaProjectorRepairable = int.tryParse(facilityCountRepairableTFMs['multi_media_projector']?.value.controller.text ?? '0') ?? 0;
      ascSectionCModel.ledTvForStudentRepairable = int.tryParse(facilityCountRepairableTFMs['led_tv_for_student']?.value.controller.text ?? '0') ?? 0;

      // Calculate totals
      ascSectionCModel.blackboardsTotal = ascSectionCModel.blackboardsWorking + ascSectionCModel.blackboardsRepairable;
      ascSectionCModel.whiteBoardsTotal = ascSectionCModel.whiteBoardsWorking + ascSectionCModel.whiteBoardsRepairable;
      ascSectionCModel.smartBoardTotal = ascSectionCModel.smartBoardWorking + ascSectionCModel.smartBoardRepairable;
      ascSectionCModel.noticeBoardTotal = ascSectionCModel.noticeBoardWorking + ascSectionCModel.noticeBoardRepairable;
      ascSectionCModel.studentChairsSingleDeskTotal = ascSectionCModel.studentChairsSingleDeskWorking + ascSectionCModel.studentChairsSingleDeskRepairable;
      ascSectionCModel.twoSeaterStudentDeskTotal = ascSectionCModel.twoSeaterStudentDeskWorking + ascSectionCModel.twoSeaterStudentDeskRepairable;
      ascSectionCModel.threeSeaterStudentDeskTotal = ascSectionCModel.threeSeaterStudentDeskWorking + ascSectionCModel.threeSeaterStudentDeskRepairable;
      ascSectionCModel.studentBenchesTotal = ascSectionCModel.studentBenchesWorking + ascSectionCModel.studentBenchesRepairable;
      ascSectionCModel.teacherChairsTotal = ascSectionCModel.teacherChairsWorking + ascSectionCModel.teacherChairsRepairable;
      ascSectionCModel.teacherTablesTotal = ascSectionCModel.teacherTablesWorking + ascSectionCModel.teacherTablesRepairable;
      ascSectionCModel.almirahsTotal = ascSectionCModel.almirahsWorking + ascSectionCModel.almirahsRepairable;
      ascSectionCModel.computersForLabTotal = ascSectionCModel.computersForLabWorking + ascSectionCModel.computersForLabRepairable;
      ascSectionCModel.computersForOfficeTotal = ascSectionCModel.computersForOfficeWorking + ascSectionCModel.computersForOfficeRepairable;
      ascSectionCModel.tabletSmartPhoneTotal = ascSectionCModel.tabletSmartPhoneWorking + ascSectionCModel.tabletSmartPhoneRepairable;
      ascSectionCModel.laptopChromebookTotal = ascSectionCModel.laptopChromebookWorking + ascSectionCModel.laptopChromebookRepairable;
      ascSectionCModel.fireExtinguisherTotal = ascSectionCModel.fireExtinguisherWorking + ascSectionCModel.fireExtinguisherRepairable;
      ascSectionCModel.scannerTotal = ascSectionCModel.scannerWorking + ascSectionCModel.scannerRepairable;
      ascSectionCModel.printerTotal = ascSectionCModel.printerWorking + ascSectionCModel.printerRepairable;
      ascSectionCModel.multiMediaProjectorTotal = ascSectionCModel.multiMediaProjectorWorking + ascSectionCModel.multiMediaProjectorRepairable;
      ascSectionCModel.ledTvForStudentTotal = ascSectionCModel.ledTvForStudentWorking + ascSectionCModel.ledTvForStudentRepairable;

      ascSectionCModel.id = await saveToLocalDB(ascSectionCModel);
      return ascSectionCModel;
    }
    return AscSectionCModel();
  }

  bool validateCFSection() {
    bool isValid = true;

    isValid &= electricityAvailableDDC.validate();
    isValid &= electricitySourceDDC.validate();

    if (electricityAvailableDDC.selectedItem.value != null &&
        electricityAvailableDDC.selectedItem.value.title == "No") {
      isValid &= reasonForNoElectricConnectionDDC.validate();
    }

    if (electricityAvailableDDC.selectedItem.value != null &&
        electricityAvailableDDC.selectedItem.value.title == "Yes") {
      isValid &= statusOfElectrificationDDC.validate();
    }
    if (electricitySourceDDC.selectedItem.value != null &&
        electricitySourceDDC.selectedItem.value.title == "KE/HESCO/SEPCO") {
      isValid &= meterDetailsDDC.validate();
    }
    if (electricitySourceDDC.selectedItem.value != null &&
        electricitySourceDDC.selectedItem.value.title == "Solar System") {
      isValid &= noOfSolarPlates.validate();
    }

    if ((studentToiletFacilityDDC.selectedItem.value?.title == "Yes") ||
        (staffToiletFacilityDDC.selectedItem.value?.title == "Yes")) {
      isValid &= toiletLockSystemAvailableDDC.validate();
    }

    if ((studentToiletFacilityDDC.selectedItem.value?.title == "Yes") ||
        (staffToiletFacilityDDC.selectedItem.value?.title == "Yes")) {
      isValid &= specialNeedsToiletAvailableDDC.validate();
    }

    if ((studentToiletFacilityDDC.selectedItem.value?.title == "Yes") ||
        (staffToiletFacilityDDC.selectedItem.value?.title == "Yes")) {
      isValid &= studentsCanLockToiletDDC.validate();
    }

    if (treePlantationDDC.selectedItem.value?.title == "Functional" ||
        treePlantationDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= treePlantationCountTFM.validate();
    }

    isValid &= boundaryWallAvailableDDC.validate();
    if(boundaryWallAvailableDDC.selectedItem.value != null &&
        boundaryWallAvailableDDC.selectedItem.value.title == "Yes"){
      isValid &= heightOfBoundaryWallAvailableDDC.validate();
      isValid &= conditionOfBoundaryWallDDC.validate();
    }
    isValid &= waterAvailableDDC.validate();
    isValid &= studentToiletFacilityDDC.validate();
    isValid &= staffToiletFacilityDDC.validate();

    if ((studentToiletFacilityDDC.selectedItem.value != null &&
        studentToiletFacilityDDC.selectedItem.value?.title == "Yes") ||
        (staffToiletFacilityDDC.selectedItem.value != null &&
            staffToiletFacilityDDC.selectedItem.value?.title == "Yes")) {
      if (functionalStudentToiletsTFM.controller.text.isNotEmpty &&
          functionalStudentToiletsTFM.controller.text.toInt > 0) {
        isValid &= functionalToiletConditionMSC.validate();
      }
      if (nonFunctionalStudentToiletsTFM.controller.text.isNotEmpty &&
          nonFunctionalStudentToiletsTFM.controller.text.toInt > 0) {
        isValid &= nonFunctionalToiletReasonsMSC.validate();
      }
    }

    isValid &= rampAvailableDDC.validate();
    isValid &= handWashFacilityDDC.validate();

    isValid &= computerLabAvailableDDC.validate();
    if(computerLabAvailableDDC.selectedItem.value!=null && (computerLabAvailableDDC.selectedItem.value.title =="Functional" || computerLabAvailableDDC.selectedItem.value.title =="Non-functional")) {
      isValid &= computerLabAttendantAvailableMSC.validate();
    }
    isValid &= chemistryLabAvailableDDC.validate();
    if(chemistryLabAvailableDDC.selectedItem.value!=null && (chemistryLabAvailableDDC.selectedItem.value.title =="Functional" || chemistryLabAvailableDDC.selectedItem.value.title =="Non-functional")) {
      isValid &= chemistryLabAttendantAvailableMSC.validate();
    }
    isValid &= biologyLabAvailableDDC.validate();
    if(biologyLabAvailableDDC.selectedItem.value!=null && (biologyLabAvailableDDC.selectedItem.value.title =="Functional" || biologyLabAvailableDDC.selectedItem.value.title =="Non-functional")) {
      isValid &= biologyLabAttendantAvailableMSC.validate();
    }
    isValid &= scienceLabAvailableDDC.validate();
    if(scienceLabAvailableDDC.selectedItem.value!=null && (scienceLabAvailableDDC.selectedItem.value.title =="Functional" || scienceLabAvailableDDC.selectedItem.value.title =="Non-functional")) {
      isValid &= scienceLabAttendantAvailableMSC.validate();
    }
    isValid &= physicsLabAvailableDDC.validate();
    if(physicsLabAvailableDDC.selectedItem.value!=null && (physicsLabAvailableDDC.selectedItem.value.title =="Functional" || physicsLabAvailableDDC.selectedItem.value.title =="Non-functional")) {
      isValid &= physicsLabAttendantAvailableMSC.validate();
    }
    isValid &= homeEconomicsLabAvailableDDC.validate();
    if(homeEconomicsLabAvailableDDC.selectedItem.value!=null && (homeEconomicsLabAvailableDDC.selectedItem.value.title =="Functional" || homeEconomicsLabAvailableDDC.selectedItem.value.title =="Non-functional")) {
      isValid &= homeEconomicsLabAttendantAvailableMSC.validate();
    }

    if (waterAvailableDDC.selectedItem.value?.title == "Yes") {
      isValid &= drinkingWaterProvisionModeDDC.validate();
      isValid &= drinkingWaterSourceMSC.validate();
    }

    if (studentToiletFacilityDDC.selectedItem.value?.title == "Yes") {
      isValid &= functionalStudentToiletsTFM.validate();
      isValid &= nonFunctionalStudentToiletsTFM.validate();
    }

    if (staffToiletFacilityDDC.selectedItem.value?.title == "Yes") {
      isValid &= functionalStaffToiletsTFM.validate();
      isValid &= nonFunctionalStaffToiletsTFM.validate();
    }

    if (handWashFacilityDDC.selectedItem.value?.title == "Yes") {
      isValid &= soapAvailableAtHandWashDDC.validate();
    }

    if (medicalFirstAidBoxDDC.selectedItem.value?.title == "Functional" ||
        medicalFirstAidBoxDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= firstAidItemsAvailableMSC.validate();
    }

    if (playGroundDDC.selectedItem.value?.title == "Functional" ||
        playGroundDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= playGroundAreaTFM.validate();
    }

    if (libraryDDC.selectedItem.value?.title == "Functional" ||
        libraryDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= libraryBooksCountTFM.validate();
    }

    if (sportsEquipmentDDC.selectedItem.value?.title == "Available") {
      isValid &= sportsEquipmentAvailableMSC.validate();
    }

    if (internetConnectionDDC.selectedItem.value?.title == "Functional" ||
        internetConnectionDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= internetConnectionTypeMSC.validate();
    }

    if(mobileServiceAvailableMSC.selectedItems !=
    [] && mobileServiceAvailableMSC.selectedItems.any((model) => model.title != "No Service")){
      isValid &= internetSignalCoverageMSC.validate();
    }

    isValid &= ictFacilityAvailableDDC.validate();
    isValid &= digitalFacilityForOnlineTeachingDDC.validate();

    isValid &= medicalFirstAidBoxDDC.validate();
    isValid &= playGroundDDC.validate();
    isValid &= libraryDDC.validate();
    isValid &= sportsEquipmentDDC.validate();
    isValid &= treePlantationDDC.validate();
    isValid &= internetConnectionDDC.validate();
    isValid &= mobileServiceAvailableMSC.validate();
    isValid &= hostelDDC.validate();
    if (hostelDDC.selectedItem.value?.title == "Functional" ||
        hostelDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= noOfHostelRoomsTFM.validate();
    }
    isValid &= canteenDDC.validate();

    if (canteenDDC.selectedItem.value?.title == "Functional" ||
        canteenDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= canteenAdministratedByDDC.validate();
    }
    isValid &= auditoriumDDC.validate();
    if (auditoriumDDC.selectedItem.value?.title == "Functional" ||
        auditoriumDDC.selectedItem.value?.title == "Non-functional") {
      isValid &= auditoriumScreenSoundSystemDDC.validate();
    }
    return isValid;
  }

  Future<void> populateSectionCData(AscSectionCModel sectionCModel) async {

    ProgressDialog().showDialog();
    ascSectionCModel = sectionCModel;

    electricityAvailableDDC.selectItemByTitle(sectionCModel.electricityAvailable);
    reasonForNoElectricConnectionDDC.selectItemByTitle(sectionCModel.reasonForNoElectricity);
    statusOfElectrificationDDC.selectItemByTitle(sectionCModel.statusOfElectrification);
    electricitySourceDDC.selectItemByTitle(sectionCModel.electricitySource);
    meterDetailsDDC.selectItemByTitle(sectionCModel.meterDetails);
    noOfSolarPlates.controller.text = sectionCModel.noOfSolarPlates.toString();
    boundaryWallAvailableDDC.selectItemByTitle(sectionCModel.boundaryWallAvailable);
    heightOfBoundaryWallAvailableDDC.selectItemByTitle(sectionCModel.heightOfBoundaryWall);
    conditionOfBoundaryWallDDC.selectItemByTitle(sectionCModel.conditionOfBoundaryWall);
    waterAvailableDDC.selectItemByTitle(sectionCModel.waterAvailable);
    studentToiletFacilityDDC.selectItemByTitle(sectionCModel.studentToiletFacility);
    staffToiletFacilityDDC.selectItemByTitle(sectionCModel.staffToiletFacility);
    if (sectionCModel.functionalToiletConditions.isNotEmpty) {
      functionalToiletConditionMSC.selectItemsFromTitles(sectionCModel.functionalToiletConditions);
    }
    if (sectionCModel.nonFunctionalToiletReasons.isNotEmpty) {
      nonFunctionalToiletReasonsMSC.selectItemsFromTitles(sectionCModel.nonFunctionalToiletReasons);
    }

    rampAvailableDDC.selectItemByTitle(sectionCModel.rampAvailable);
    handWashFacilityDDC.selectItemByTitle(sectionCModel.handWashFacility);

    drinkingWaterSourceMSC.selectItemsFromTitles(sectionCModel.drinkingWaterSource);
    drinkingWaterProvisionModeDDC.selectItemByTitle(sectionCModel.drinkingWaterProvisionMode);
    toiletLockSystemAvailableDDC.selectItemByTitle(sectionCModel.toiletLockSystemAvailable);
    specialNeedsToiletAvailableDDC.selectItemByTitle(sectionCModel.specialNeedsToiletAvailable);
    studentsCanLockToiletDDC.selectItemByTitle(sectionCModel.studentsCanLockToilet);
    soapAvailableAtHandWashDDC.selectItemByTitle(sectionCModel.soapAvailableAtHandWash);

    functionalStudentToiletsTFM.controller.text = sectionCModel.functionalStudentToilets.toString();
    nonFunctionalStudentToiletsTFM.controller.text = sectionCModel.nonFunctionalStudentToilets.toString();
    functionalStaffToiletsTFM.controller.text = sectionCModel.functionalStaffToilets.toString();
    nonFunctionalStaffToiletsTFM.controller.text = sectionCModel.nonFunctionalStaffToilets.toString();

    firstAidItemsAvailableMSC.selectItemsFromTitles(sectionCModel.firstAidItemsAvailable);
    libraryBooksCountTFM.controller.text = sectionCModel.libraryBooksCount.toString();
    sportsEquipmentAvailableMSC.selectItemsFromTitles(sectionCModel.sportsEquipmentAvailable);
    treePlantationCountTFM.controller.text = sectionCModel.treePlantationCount.toString();
    internetConnectionTypeMSC.selectItemsFromTitles(sectionCModel.internetConnectionType);
    internetSignalCoverageMSC.selectItemsFromTitles(sectionCModel.internetSignalCoverage);

    ////
    if (sectionCModel.drinkingWaterProvisionMode.isNotEmpty) {
      drinkingWaterProvisionModeDDC.selectItemByTitle(sectionCModel.drinkingWaterProvisionMode);
    }

    if (sectionCModel.drinkingWaterSource.isNotEmpty) {
      drinkingWaterSourceMSC.selectItemsFromTitles(sectionCModel.drinkingWaterSource);
    }

    if (sectionCModel.functionalStudentToilets > 0 || sectionCModel.nonFunctionalStudentToilets > 0) {
      functionalStudentToiletsTFM.controller.text = sectionCModel.functionalStudentToilets.toString();
      nonFunctionalStudentToiletsTFM.controller.text = sectionCModel.nonFunctionalStudentToilets.toString();
    }

    if (sectionCModel.functionalStaffToilets > 0 || sectionCModel.nonFunctionalStaffToilets > 0) {
      functionalStaffToiletsTFM.controller.text = sectionCModel.functionalStaffToilets.toString();
      nonFunctionalStaffToiletsTFM.controller.text = sectionCModel.nonFunctionalStaffToilets.toString();
    }

    if (sectionCModel.soapAvailableAtHandWash.isNotEmpty) {
      soapAvailableAtHandWashDDC.selectItemByTitle(sectionCModel.soapAvailableAtHandWash);
    }

    if (sectionCModel.firstAidItemsAvailable.isNotEmpty) {
      firstAidItemsAvailableMSC.selectItemsFromTitles(sectionCModel.firstAidItemsAvailable);
    }

    if (sectionCModel.playGroundArea > 0) {
      playGroundAreaTFM.controller.text = sectionCModel.playGroundArea.toString();
    }

    if (sectionCModel.libraryBooksCount > 0) {
      libraryBooksCountTFM.controller.text = sectionCModel.libraryBooksCount.toString();
    }

    if (sectionCModel.sportsEquipmentAvailable.isNotEmpty) {
      sportsEquipmentAvailableMSC.selectItemsFromTitles(sectionCModel.sportsEquipmentAvailable);
    }

    if (sectionCModel.internetConnectionType.isNotEmpty) {
      internetConnectionTypeMSC.selectItemsFromTitles(sectionCModel.internetConnectionType);
    }

    computerLabAvailableDDC.selectItemByTitle(sectionCModel.computerLabAvailable);
    computerLabAttendantAvailableMSC.selectItemsFromTitles(sectionCModel.computerLabAttendantAvailable);
    chemistryLabAvailableDDC.selectItemByTitle(sectionCModel.chemistryLabAvailable);
    chemistryLabAttendantAvailableMSC.selectItemsFromTitles(sectionCModel.chemistryLabAttendantAvailable);
    biologyLabAvailableDDC.selectItemByTitle(sectionCModel.biologyLabAvailable);
    biologyLabAttendantAvailableMSC.selectItemsFromTitles(sectionCModel.biologyLabAttendantAvailable);
    scienceLabAvailableDDC.selectItemByTitle(sectionCModel.scienceLabAvailable);
    scienceLabAttendantAvailableMSC.selectItemsFromTitles(sectionCModel.scienceLabAttendantAvailable);
    physicsLabAvailableDDC.selectItemByTitle(sectionCModel.physicsLabAvailable);
    physicsLabAttendantAvailableMSC.selectItemsFromTitles(sectionCModel.physicsLabAttendantAvailable);
    homeEconomicsLabAvailableDDC.selectItemByTitle(sectionCModel.homeEconomicsLabAvailable);
    homeEconomicsLabAttendantAvailableMSC.selectItemsFromTitles(sectionCModel.homeEconomicsLabAttendantAvailable);

    ictFacilityAvailableDDC.selectItemByTitle(sectionCModel.ictFacilityAvailable);
    digitalFacilityForOnlineTeachingDDC.selectItemByTitle(sectionCModel.digitalFacilityForOnlineTeaching);

    medicalFirstAidBoxDDC.selectItemByTitle(sectionCModel.medicalFirstAidBox);
    playGroundDDC.selectItemByTitle(sectionCModel.playGround);
    libraryDDC.selectItemByTitle(sectionCModel.library);
    sportsEquipmentDDC.selectItemByTitle(sectionCModel.sportsEquipment);
    treePlantationDDC.selectItemByTitle(sectionCModel.treePlantation);
    internetConnectionDDC.selectItemByTitle(sectionCModel.internetConnection);
    mobileServiceAvailableMSC.selectItemsFromTitles(sectionCModel.mobileServiceAvailable);
    hostelDDC.selectItemByTitle(sectionCModel.hostel);
    canteenDDC.selectItemByTitle(sectionCModel.canteen);
    auditoriumDDC.selectItemByTitle(sectionCModel.auditorium);
    noOfHostelRoomsTFM.controller.text = sectionCModel.noOfHostelRooms;
    canteenAdministratedByDDC.selectItemByTitle(sectionCModel.canteenAdministratedBy);
    auditoriumScreenSoundSystemDDC.selectItemByTitle(sectionCModel.auditoriumScreenSoundSystem);

    facilityCountWorkingTFMs['blackboards']?.value.controller.text = sectionCModel.blackboardsWorking.toString();
    facilityCountWorkingTFMs['white_boards']?.value.controller.text = sectionCModel.whiteBoardsWorking.toString();
    facilityCountWorkingTFMs['smart_board']?.value.controller.text = sectionCModel.smartBoardWorking.toString();
    facilityCountWorkingTFMs['notice_board']?.value.controller.text = sectionCModel.noticeBoardWorking.toString();
    facilityCountWorkingTFMs['student_chairs_single_desk']?.value.controller.text = sectionCModel.studentChairsSingleDeskWorking.toString();
    facilityCountWorkingTFMs['two_seater_student_desk']?.value.controller.text = sectionCModel.twoSeaterStudentDeskWorking.toString();
    facilityCountWorkingTFMs['three_seater_student_desk']?.value.controller.text = sectionCModel.threeSeaterStudentDeskWorking.toString();
    facilityCountWorkingTFMs['student_benches']?.value.controller.text = sectionCModel.studentBenchesWorking.toString();
    facilityCountWorkingTFMs['teacher_chairs']?.value.controller.text = sectionCModel.teacherChairsWorking.toString();
    facilityCountWorkingTFMs['teacher_tables']?.value.controller.text = sectionCModel.teacherTablesWorking.toString();
    facilityCountWorkingTFMs['almirahs']?.value.controller.text = sectionCModel.almirahsWorking.toString();
    facilityCountWorkingTFMs['computers_for_lab']?.value.controller.text = sectionCModel.computersForLabWorking.toString();
    facilityCountWorkingTFMs['computers_for_office']?.value.controller.text = sectionCModel.computersForOfficeWorking.toString();
    facilityCountWorkingTFMs['tablet_smart_phone']?.value.controller.text = sectionCModel.tabletSmartPhoneWorking.toString();
    facilityCountWorkingTFMs['laptop_chromebook']?.value.controller.text = sectionCModel.laptopChromebookWorking.toString();
    facilityCountWorkingTFMs['fire_extinguisher']?.value.controller.text = sectionCModel.fireExtinguisherWorking.toString();
    facilityCountWorkingTFMs['scanner']?.value.controller.text = sectionCModel.scannerWorking.toString();
    facilityCountWorkingTFMs['printer']?.value.controller.text = sectionCModel.printerWorking.toString();
    facilityCountWorkingTFMs['multi_media_projector']?.value.controller.text = sectionCModel.multiMediaProjectorWorking.toString();
    facilityCountWorkingTFMs['led_tv_for_student']?.value.controller.text = sectionCModel.ledTvForStudentWorking.toString();

    facilityCountRepairableTFMs['blackboards']?.value.controller.text = sectionCModel.blackboardsRepairable.toString();
    facilityCountRepairableTFMs['white_boards']?.value.controller.text = sectionCModel.whiteBoardsRepairable.toString();
    facilityCountRepairableTFMs['smart_board']?.value.controller.text = sectionCModel.smartBoardRepairable.toString();
    facilityCountRepairableTFMs['notice_board']?.value.controller.text = sectionCModel.noticeBoardRepairable.toString();
    facilityCountRepairableTFMs['student_chairs_single_desk']?.value.controller.text = sectionCModel.studentChairsSingleDeskRepairable.toString();
    facilityCountRepairableTFMs['two_seater_student_desk']?.value.controller.text = sectionCModel.twoSeaterStudentDeskRepairable.toString();
    facilityCountRepairableTFMs['three_seater_student_desk']?.value.controller.text = sectionCModel.threeSeaterStudentDeskRepairable.toString();
    facilityCountRepairableTFMs['student_benches']?.value.controller.text = sectionCModel.studentBenchesRepairable.toString();
    facilityCountRepairableTFMs['teacher_chairs']?.value.controller.text = sectionCModel.teacherChairsRepairable.toString();
    facilityCountRepairableTFMs['teacher_tables']?.value.controller.text = sectionCModel.teacherTablesRepairable.toString();
    facilityCountRepairableTFMs['almirahs']?.value.controller.text = sectionCModel.almirahsRepairable.toString();
    facilityCountRepairableTFMs['computers_for_lab']?.value.controller.text = sectionCModel.computersForLabRepairable.toString();
    facilityCountRepairableTFMs['computers_for_office']?.value.controller.text = sectionCModel.computersForOfficeRepairable.toString();
    facilityCountRepairableTFMs['tablet_smart_phone']?.value.controller.text = sectionCModel.tabletSmartPhoneRepairable.toString();
    facilityCountRepairableTFMs['laptop_chromebook']?.value.controller.text = sectionCModel.laptopChromebookRepairable.toString();
    facilityCountRepairableTFMs['fire_extinguisher']?.value.controller.text = sectionCModel.fireExtinguisherRepairable.toString();
    facilityCountRepairableTFMs['scanner']?.value.controller.text = sectionCModel.scannerRepairable.toString();
    facilityCountRepairableTFMs['printer']?.value.controller.text = sectionCModel.printerRepairable.toString();
    facilityCountRepairableTFMs['multi_media_projector']?.value.controller.text = sectionCModel.multiMediaProjectorRepairable.toString();
    facilityCountRepairableTFMs['led_tv_for_student']?.value.controller.text = sectionCModel.ledTvForStudentRepairable.toString();

    facilityCountTotalTFMs['blackboards']?.value.controller.text = (sectionCModel.blackboardsWorking + sectionCModel.blackboardsRepairable).toString();
    facilityCountTotalTFMs['white_boards']?.value.controller.text = (sectionCModel.whiteBoardsWorking + sectionCModel.whiteBoardsRepairable).toString();
    facilityCountTotalTFMs['smart_board']?.value.controller.text = (sectionCModel.smartBoardWorking + sectionCModel.smartBoardRepairable).toString();
    facilityCountTotalTFMs['notice_board']?.value.controller.text = (sectionCModel.noticeBoardWorking + sectionCModel.noticeBoardRepairable).toString();
    facilityCountTotalTFMs['student_chairs_single_desk']?.value.controller.text = (sectionCModel.studentChairsSingleDeskWorking + sectionCModel.studentChairsSingleDeskRepairable).toString();
    facilityCountTotalTFMs['two_seater_student_desk']?.value.controller.text = (sectionCModel.twoSeaterStudentDeskWorking + sectionCModel.twoSeaterStudentDeskRepairable).toString();
    facilityCountTotalTFMs['three_seater_student_desk']?.value.controller.text = (sectionCModel.threeSeaterStudentDeskWorking + sectionCModel.threeSeaterStudentDeskRepairable).toString();
    facilityCountTotalTFMs['student_benches']?.value.controller.text = (sectionCModel.studentBenchesWorking + sectionCModel.studentBenchesRepairable).toString();
    facilityCountTotalTFMs['teacher_chairs']?.value.controller.text = (sectionCModel.teacherChairsWorking + sectionCModel.teacherChairsRepairable).toString();
    facilityCountTotalTFMs['teacher_tables']?.value.controller.text = (sectionCModel.teacherTablesWorking + sectionCModel.teacherTablesRepairable).toString();
    facilityCountTotalTFMs['almirahs']?.value.controller.text = (sectionCModel.almirahsWorking + sectionCModel.almirahsRepairable).toString();
    facilityCountTotalTFMs['computers_for_lab']?.value.controller.text = (sectionCModel.computersForLabWorking + sectionCModel.computersForLabRepairable).toString();
    facilityCountTotalTFMs['computers_for_office']?.value.controller.text = (sectionCModel.computersForOfficeWorking + sectionCModel.computersForOfficeRepairable).toString();
    facilityCountTotalTFMs['tablet_smart_phone']?.value.controller.text = (sectionCModel.tabletSmartPhoneWorking + sectionCModel.tabletSmartPhoneRepairable).toString();
    facilityCountTotalTFMs['laptop_chromebook']?.value.controller.text = (sectionCModel.laptopChromebookWorking + sectionCModel.laptopChromebookRepairable).toString();
    facilityCountTotalTFMs['fire_extinguisher']?.value.controller.text = (sectionCModel.fireExtinguisherWorking + sectionCModel.fireExtinguisherRepairable).toString();
    facilityCountTotalTFMs['scanner']?.value.controller.text = (sectionCModel.scannerWorking + sectionCModel.scannerRepairable).toString();
    facilityCountTotalTFMs['printer']?.value.controller.text = (sectionCModel.printerWorking + sectionCModel.printerRepairable).toString();
    facilityCountTotalTFMs['multi_media_projector']?.value.controller.text = (sectionCModel.multiMediaProjectorWorking + sectionCModel.multiMediaProjectorRepairable).toString();
    facilityCountTotalTFMs['led_tv_for_student']?.value.controller.text = (sectionCModel.ledTvForStudentWorking + sectionCModel.ledTvForStudentRepairable).toString();

    ProgressDialog().dismissDialog();
  }

  Future<int> saveToLocalDB(AscSectionCModel sectionCModel) async {
    return await _ascSectionCFloorService.saveOrUpdateSectionCModel(ascSectionCModel: sectionCModel);
  }

  void removeFocus() {
    noOfSolarPlates.removeFocus;
    functionalStudentToiletsTFM.removeFocus;
    nonFunctionalStudentToiletsTFM.removeFocus;
    functionalStaffToiletsTFM.removeFocus;
    nonFunctionalStaffToiletsTFM.removeFocus;
    libraryBooksCountTFM.removeFocus;
    treePlantationCountTFM.removeFocus;
    playGroundAreaTFM.removeFocus;
    noOfHostelRoomsTFM.removeFocus;

    for (var tfm in facilityCountWorkingTFMs.values) {
      tfm.value.removeFocus;
    }
    for (var tfm in facilityCountRepairableTFMs.values) {
      tfm.value.removeFocus;
    }
  }
}