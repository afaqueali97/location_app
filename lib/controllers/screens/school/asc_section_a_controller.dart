import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/local_db/services/school/asc_section_a_floor_service.dart';
import 'package:rsu_mobile/models/asc_form/adjacent_school_model.dart';
import 'package:rsu_mobile/models/school_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/date_time_manager.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import '../../../local_db/services/metadata/metadata_floor_service.dart';
import '../../../models/asc_form/asc_section_a_model.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/dummy_data.dart';
import '../../../utils/log.dart';
import '../../../utils/text_filter.dart';
import '../../../web_services/general_service.dart';
import '../../widgets/text_field_manager.dart';

class ASCSectionAController {

  // TFM for General Info Section
  final TextFieldManager visitDateTFM = TextFieldManager('Form Filling / Visit Date and Time');
  final TextFieldManager yearTFM = TextFieldManager('Year', length: 7);
  final TextFieldManager latitudeTFM = TextFieldManager('Lat (N)',filter: TextFilter.decimal, mandatory: false);
  final TextFieldManager longitudeTFM = TextFieldManager('Lon (E)',filter: TextFilter.decimal, mandatory: false);
  final TextFieldManager clusterCodeTFM = TextFieldManager('Cluster Code', filter: TextFilter.number, length: 5, mandatory: false);
  final TextFieldManager schoolNamePrefixTFM = TextFieldManager('School Name with Prefix as per SEMIS Record', filter: TextFilter.name, mandatory: false);
  final TextFieldManager yearOfEstablishmentTFM = TextFieldManager('Year of Establishment', filter: TextFilter.number, length: 4, mandatory: false);
  final TextFieldManager phoneTFM = TextFieldManager('Phone', filter: TextFilter.mobile,mandatory: false);
  final TextFieldManager presentAddressTFM = TextFieldManager('Present Address', mandatory: false);
  final TextFieldManager nationalAssemblyTFM = TextFieldManager('National Assembly(NA)',filter: TextFilter.number, mandatory: false,length: 3);
  final TextFieldManager provincialAssemblyTFM = TextFieldManager('Provincial Assembly(PS)',filter: TextFilter.number, mandatory: false, length: 3);
  final TextFieldManager noOfSEFSchoolTFM = TextFieldManager('No. of SEF School(s)', mandatory: false, filter: TextFilter.number, length: 2);
  final TextFieldManager noOfPrivateSchoolTFM = TextFieldManager('No. of Private School(s)', mandatory: false, filter: TextFilter.number, length: 2);
  final TextFieldManager semisMainGateTFM = TextFieldManager('SEMIS code of Main School', filter: TextFilter.number, length: 9);
  final TextFieldManager noOfMergeSchoolTFM = TextFieldManager('No. of Merge School(s)', filter: TextFilter.number, length: 2);
  final TextFieldManager noOfFeedersTFM = TextFieldManager('How many Feeder Schools', filter: TextFilter.number, length: 3);
  final TextFieldManager nameOfCHTTFM = TextFieldManager('Write name of Cluster Head Teacher', filter: TextFilter.name);
  final TextFieldManager nameOfAdopterTFM = TextFieldManager('Adopter Name', filter: TextFilter.name);
  final TextFieldManager numberOfAdopterTFM = TextFieldManager('Adopter Contact', filter: TextFilter.mobile);
  final DateTimeManager dateOfAdopterDTM = DateTimeManager("Date of Adoption",firstDate: DateTime(1900),lastDate: DateTime.now());


  // Dropdown Controllers for General Info Section

  final DropdownController districtDDC = DropdownController(title: 'District', items: RxList());
  final DropdownController talukaDDC = DropdownController(title: 'Taluka', items: RxList([]));
  final DropdownController ucDDC = DropdownController(title: 'UC/MC/TC', items: RxList([]));
  final DropdownController dehDDC = DropdownController(title: 'Deh', items: RxList([]),mandatory: false);
  final DropdownController tappaDDC = DropdownController(title: 'Tappa', items: RxList([]), mandatory: false);
  final DropdownController regionDDC = DropdownController(title: 'Region', items: RxList([]));
  final DropdownController villageDDC = DropdownController(title: 'Village / Mohalla', items: RxList([]), mandatory: false);
  final DropdownController schoolAdministrationDDC = DropdownController(title: 'School Administration', items: RxList(DummyData.getSchoolAdministration));
  final DropdownController semisCodeDDC = DropdownController(title: 'SEMIS Code / Tracking ID', items: RxList(DummyData.getSemisCodes));
  final DropdownController schoolStatusDetailDDC = DropdownController(title: 'Status Detail', items: RxList(DummyData.getSchoolStatus));
  final DropdownController schoolCLoseDurationDDC = DropdownController(title: 'School duration of closure', items: RxList(DummyData.getDurationClose));
  final DropdownController schoolReasonCloseDDC = DropdownController(title: 'Write major reason for closure', items: RxList(DummyData.getMajorReasonClose));
  final DropdownController isBranchSchoolDDC = DropdownController(title: 'Is this Branch School ?', items: RxList(DummyData.getYesNoChoices));
  final DropdownController isCampusSchoolDDC = DropdownController(title: 'Is this a Campus School?', items: RxList(DummyData.getYesNoChoices));

  // Multi-select-checkbox Controllers
  final MultiSelectionCheckboxController visibleLocationMSC = MultiSelectionCheckboxController(title: 'Valid 9 Digit SEMIS code Displayed on Main Gate or Visible Location?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController locationMSC = MultiSelectionCheckboxController(title: 'Location', items: RxList(DummyData.getLocation), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController schoolLocatedMSC = MultiSelectionCheckboxController(title: 'School located in which area', items: RxList(DummyData.getSchoolLocated), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController levelMSC = MultiSelectionCheckboxController(title: 'Level', items: RxList(DummyData.getLevel), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController genderMSC = MultiSelectionCheckboxController(title: 'Gender / Category', items: RxList(DummyData.getSchoolGenders), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController shiftMSC = MultiSelectionCheckboxController(title: 'Shift', items: RxList(DummyData.getShift), selectedItems: RxList(), maxSelection: 1, mandatory: false);
  final MultiSelectionCheckboxController isClusterHubSchoolMSC = MultiSelectionCheckboxController(title: 'Is This a Cluster Hub School?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isAdoptedSchoolMSC = MultiSelectionCheckboxController(title: 'Is this an adopted School?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isCHTGazzetedOfficerMSC = MultiSelectionCheckboxController(title: 'Is Cluster Head teacher Gazzeted Officer', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController whoIsSchoolAdopterMSC = MultiSelectionCheckboxController(title: 'Who is the school adopter?', items: RxList(DummyData.getSchoolAdopter), selectedItems: RxList(), maxSelection: 1);

  final List<AdjacentSchoolModel> adjacentSchools = <AdjacentSchoolModel>[].obs;

  AscSectionAModel generalInfoModel = AscSectionAModel();
  RxBool isSchoolNameShow = false.obs;

  void onCampusSchoolChanged(dynamic selectedItem) {
    if (selectedItem != null) {
      if(selectedItem.title == 'Yes') {
        isBranchSchoolDDC.selectedItem.value = DummyData.getYesNoChoices.firstWhereOrNull((item) => item.title == 'No');
      }
    }
  }

  void onBranchSchoolChanged(dynamic selectedItem) {
    if (selectedItem != null) {
      if(selectedItem.title == 'Yes') {
        isCampusSchoolDDC.selectedItem.value = DummyData.getYesNoChoices.firstWhereOrNull((item) => item.title == 'No');
      }
    }
  }
  

  Future<void> loadLocationData() async {
    ProgressDialog().showDialog();
    districtDDC.items.value = await GeneralService().getDistrictList();
    talukaDDC.items.value = await GeneralService().getTalukaList();
    ucDDC.items.value = await GeneralService().getUCList();
    dehDDC.items.value = await GeneralService().getDehList();
    villageDDC.items.value = await GeneralService().getVillageList();
    tappaDDC.items.value = await GeneralService().getDehList();
    regionDDC.items.value = await GeneralService().getDistrictList();
    visitDateTFM.controller.text = DateTime.now().toString().formatDateWithDays;
    yearTFM.controller.text = '${DateTime.now().year}-${(DateTime.now().year + 1).toString().substring(2)}';
    ProgressDialog().dismissDialog();
  }

  void onSemisCodeChanged(dynamic selectedItem) async {
    if (selectedItem != null) {
     SchoolModel schoolModel = DummyData().getSchoolDataBySemisCode(selectedItem.id);
     latitudeTFM.controller.text = schoolModel.gpsCoordinatesLatitude;
     longitudeTFM.controller.text = schoolModel.gpsCoordinatesLongitude;
     clusterCodeTFM.controller.text = schoolModel.clusterCode ;
     schoolNamePrefixTFM.controller.text = schoolModel.schoolName ;
     isSchoolNameShow.value = schoolModel.schoolName.isNotEmpty;
     presentAddressTFM.controller.text = schoolModel.address ;
     ucDDC.selectedItem.value =  ucDDC.items.firstWhereOrNull((item) => item.title == schoolModel.unionCouncil);
     districtDDC.selectedItem.value =  districtDDC.items.firstWhereOrNull((item) => item.title == schoolModel.district) ;
     talukaDDC.selectedItem.value =  talukaDDC.items.firstWhereOrNull((item) => item.title == schoolModel.taluka);
     regionDDC.selectedItem.value = regionDDC.items.firstWhereOrNull((item) => item.title == schoolModel.division) ;
     schoolAdministrationDDC.selectedItem.value =  schoolAdministrationDDC.items.firstWhereOrNull((item) => item.id == schoolModel.schoolAdministration) ;
     schoolStatusDetailDDC.selectedItem.value =  schoolStatusDetailDDC.items.firstWhereOrNull((item) => item.title == schoolModel.status);
     genderMSC.selectItemsFromTitles(schoolModel.gender );
     levelMSC.selectItemsFromTitles(schoolModel.level );
     shiftMSC.selectItemsFromTitles(schoolModel.shift );
       }
  }

  void clearSchoolSemisCodeData(){
    latitudeTFM.controller.clear();
    longitudeTFM.controller.clear();
    clusterCodeTFM.controller.clear();
    schoolNamePrefixTFM.controller.clear();
    presentAddressTFM.controller.clear();
    ucDDC.selectedItem.value = null;
    districtDDC.selectedItem.value = null;
    talukaDDC.selectedItem.value = null;
    regionDDC.selectedItem.value = null;
    levelMSC.selectedItems.value = [];
    shiftMSC.selectedItems.value = [];
    schoolAdministrationDDC.selectedItem.value = null;

  }

  void onDistrictChanged(dynamic selectedItem) async {
    talukaDDC.selectedItem.value = null;
    ucDDC.selectedItem.value = null;
    dehDDC.selectedItem.value = null;
    regionDDC.selectedItem.value = null;
    villageDDC.selectedItem.value = null;
    talukaDDC.items.value= await MetadataFloorService().getTalukaByDistrictId(districtId: selectedItem.id);
  }

  void onTalukaChanged(dynamic selectedItem) async {
    ucDDC.selectedItem.value = null;
    dehDDC.selectedItem.value = null;
    regionDDC.selectedItem.value = null;
    villageDDC.selectedItem.value = null;
    ucDDC.items.value = await MetadataFloorService().getUCListByTalukaId(talukaId: selectedItem.id);
  }

  void onUCChanged(dynamic selectedItem) async {
    regionDDC.selectedItem.value = null;
    dehDDC.selectedItem.value = null;
    villageDDC.selectedItem.value = null;
    dehDDC.items.value = await MetadataFloorService().getDehListByUcId(ucId: selectedItem.id);
  }

  void onDehChanged(dynamic selectedItem) async {
    villageDDC.selectedItem.value = null;
    regionDDC.selectedItem.value = null;
    villageDDC.items.value = await MetadataFloorService().getVillageListByDehId(dehId: selectedItem.id);
  }

  void onVillageChanged(dynamic selectedItem) async {
    tappaDDC.selectedItem.value = null;
    tappaDDC.items.value= DummyData().generateMissionItems(selectedItem.title);
  }

  void onTappaChanged(dynamic selectedItem) {
    // Handle Tappa change if needed
  }



  Future<AscSectionAModel> onSubmitPressed({required int ascId}) async{
    removeFocus();
    if (validateGeneralInfoSection()) {
      generalInfoModel
        ..ascId = ascId
        ..visitDate = visitDateTFM.controller.text
        ..year = yearTFM.controller.text
        ..longitude = longitudeTFM.controller.text
        ..latitude = latitudeTFM.controller.text
        ..semisCode = semisCodeDDC.selectedItem.value?.title ?? ''
        ..clusterCode = clusterCodeTFM.controller.text
        ..schoolNamePrefix = schoolNamePrefixTFM.controller.text
        ..yearOfEstablishment = yearOfEstablishmentTFM.controller.text
        ..phone = phoneTFM.controller.text
        ..presentAddress = presentAddressTFM.controller.text
        ..district = districtDDC.selectedItem.value?.title ?? ''
        ..taluka = talukaDDC.selectedItem.value?.title ?? ''
        ..uc = ucDDC.selectedItem.value?.title ?? ''
        ..deh = dehDDC.selectedItem.value?.title ?? ''
        ..tappa = tappaDDC.selectedItem.value?.title ?? ''
        ..region = regionDDC.selectedItem.value?.title ?? ''
        ..village = villageDDC.selectedItem.value?.title ?? ''
        ..schoolAdministration = schoolAdministrationDDC.selectedItem.value?.title ?? ''
        ..nationalAssembly = nationalAssemblyTFM.controller.text
        ..provincialAssembly = provincialAssemblyTFM.controller.text
        ..visibleLocation = visibleLocationMSC.allSelectedItemTitles
        ..location = locationMSC.allSelectedItemTitles
        ..schoolLocation = schoolLocatedMSC.allSelectedItemTitles
        ..level = levelMSC.allSelectedItemTitles
        ..gender = genderMSC.allSelectedItemTitles
        ..shift = shiftMSC.allSelectedItemTitles
        ..schoolDetail = schoolStatusDetailDDC.selectedItem.value?.title ?? ''
        ..isBranchSchool = isBranchSchoolDDC.selectedItem.value?.title ?? ''
        ..isCampusSchool = isCampusSchoolDDC.selectedItem.value?.title ?? ''
        ..isClusterHubSchool = isClusterHubSchoolMSC.allSelectedItemTitles
        ..isAdoptedSchool = isAdoptedSchoolMSC.allSelectedItemTitles
        ..whoIsAdopted = whoIsSchoolAdopterMSC.allSelectedItemTitles
        ..whoIsAdoptedOtherSpecify = whoIsSchoolAdopterMSC.otherTFController.controller.text
        ..noOfSEFSchool = noOfSEFSchoolTFM.controller.text
        ..noOfPrivateSchool = noOfPrivateSchoolTFM.controller.text
        ..noOfMergeSchool = noOfMergeSchoolTFM.controller.text
        ..semisMainCode = semisMainGateTFM.controller.text
        ..adoptedName = nameOfAdopterTFM.controller.text
        ..adoptedPhone = numberOfAdopterTFM.controller.text
        ..schoolDuration = schoolCLoseDurationDDC.selectedItem.value?.title ?? ''
        ..majorReason = schoolReasonCloseDDC.selectedItem.value?.title ?? ''
        ..adoptedDate = dateOfAdopterDTM.dateTime.toString().split(" ").first
        ..chtGazzetedOfficer = isCHTGazzetedOfficerMSC.selectedItem.title
        ..noOfFeederSchool = noOfFeedersTFM.controller.text
        ..nameOfCHT = nameOfCHTTFM.controller.text
        ..adjacentSchools = adjacentSchools;

      Log.debug('ASC Section A Data: ${generalInfoModel.toJson()}', tag: "ASC_SECTION_A_CONTROLLER");

      generalInfoModel.id = await saveToLocalDB(generalInfoModel);
      return generalInfoModel;
    }
    return AscSectionAModel();
  }

  bool validateGeneralInfoSection() {
    bool isValid = true;

    isValid &= visitDateTFM.validate();
    // isValid &= yearTFM.validate();
    isValid &= semisCodeDDC.validate();
    isValid &= clusterCodeTFM.validate();
    // isValid &= schoolNamePrefixTFM.validate();
    isValid &= yearOfEstablishmentTFM.validate();
    isValid &= phoneTFM.validate();
    isValid &= presentAddressTFM.validate();
    // isValid &= districtDDC.validate();
    // isValid &= talukaDDC.validate();
    // isValid &= ucDDC.validate();
    isValid &= dehDDC.validate();
    isValid &= tappaDDC.validate();
    // isValid &= regionDDC.validate();
    isValid &= villageDDC.validate();
    isValid &= schoolAdministrationDDC.validate();
    isValid &= nationalAssemblyTFM.validate();
    isValid &= provincialAssemblyTFM.validate();
    isValid &= visibleLocationMSC.validate();
    isValid &= locationMSC.validate();
    isValid &= schoolLocatedMSC.validate();
    // isValid &= levelMSC.validate();
    isValid &= genderMSC.validate();
    isValid &= shiftMSC.validate();
    isValid &= noOfSEFSchoolTFM.validate();
    isValid &= noOfPrivateSchoolTFM.validate();
    isValid &= validateAdjacentSchoolSection();

    isValid &= schoolStatusDetailDDC.validate();
    if (schoolStatusDetailDDC.selectedItem.value?.title == 'Closed') {
      isValid &= schoolCLoseDurationDDC.validate();
      isValid &= schoolReasonCloseDDC.validate();
    }
    isValid &= isBranchSchoolDDC.validate();
    if (isBranchSchoolDDC.selectedItem.value?.title.toString().toLowerCase() == 'yes') {
      isValid &= semisMainGateTFM.validate();
    }
    isValid &= isCampusSchoolDDC.validate();
    if (isCampusSchoolDDC.selectedItem.value?.title.toString().toLowerCase() == 'yes') {
      isValid &= noOfMergeSchoolTFM.validate();
    }
    isValid &= isClusterHubSchoolMSC.validate();
    if(isClusterHubSchoolMSC.isYesSelected) {
      isValid &= noOfFeedersTFM.validate();
      isValid &= nameOfCHTTFM.validate();
      isValid &= isCHTGazzetedOfficerMSC.validate();
    }
    isValid &= isAdoptedSchoolMSC.validate();
    if (isAdoptedSchoolMSC.isYesSelected) {
      isValid &= whoIsSchoolAdopterMSC.validate();
      isValid &= dateOfAdopterDTM.validateDate();
      isValid &= nameOfAdopterTFM.validate();
      isValid &= numberOfAdopterTFM.validate();
    }
    return isValid;
  }

  bool validateAdjacentSchoolSection() {
    bool isValid = true;
    for (var school in adjacentSchools) {
      isValid &= school.semisCode.isNotEmpty;
      isValid &= school.schoolName.isNotEmpty;
      isValid &= school.type.isNotEmpty;
      isValid &= school.distance.isNotEmpty;
    }
    return isValid;
  }

  void populateSectionAData(AscSectionAModel ascSectionA) async{
    // Log.debug('Populate ASC Section A Data: ${ascSectionA.toJson()}', tag: "ASC_SECTION_A_CONTROLLER");
    generalInfoModel = ascSectionA;
    latitudeTFM.controller.text = ascSectionA.latitude;
    longitudeTFM.controller.text = ascSectionA.longitude;
    clusterCodeTFM.controller.text = ascSectionA.clusterCode;
    schoolNamePrefixTFM.controller.text = ascSectionA.schoolNamePrefix;
    yearOfEstablishmentTFM.controller.text = ascSectionA.yearOfEstablishment;
    phoneTFM.controller.text = ascSectionA.phone;
    presentAddressTFM.controller.text = ascSectionA.presentAddress;
    nationalAssemblyTFM.controller.text = ascSectionA.nationalAssembly;
    provincialAssemblyTFM.controller.text = ascSectionA.provincialAssembly;
    noOfSEFSchoolTFM.controller.text = ascSectionA.noOfSEFSchool;
    noOfPrivateSchoolTFM.controller.text = ascSectionA.noOfPrivateSchool;
    semisMainGateTFM.controller.text = ascSectionA.semisMainCode;
    noOfMergeSchoolTFM.controller.text = ascSectionA.noOfMergeSchool;
    noOfFeedersTFM.controller.text = ascSectionA.noOfFeederSchool;
    nameOfCHTTFM.controller.text = ascSectionA.nameOfCHT;
    nameOfAdopterTFM.controller.text = ascSectionA.adoptedName;
    numberOfAdopterTFM.controller.text = ascSectionA.adoptedPhone;

    // Set the date format
    if(ascSectionA.visitDate.isNotEmpty){
      visitDateTFM.controller.text = ascSectionA.visitDate.formatDateWithDays;
      yearTFM.controller.text = ascSectionA.year;
    }
    dateOfAdopterDTM.formattedDateTime.value =  ascSectionA.adoptedDate.formatDate;
    dateOfAdopterDTM.dateTime = ascSectionA.adoptedDate.parseToDateTime;

    // Populate dropdowns with existing data
    districtDDC.selectedItem.value = districtDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.district);
    talukaDDC.selectedItem.value = talukaDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.taluka);
    ucDDC.selectedItem.value = ucDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.uc);
    dehDDC.selectedItem.value = dehDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.deh);
    tappaDDC.selectedItem.value = tappaDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.tappa);
    regionDDC.selectedItem.value = regionDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.region);
    villageDDC.selectedItem.value = villageDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.village);
    schoolAdministrationDDC.selectedItem.value = schoolAdministrationDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.schoolAdministration);
    semisCodeDDC.selectedItem.value = semisCodeDDC.items.firstWhereOrNull((item) => item.title == ascSectionA.semisCode);
    schoolStatusDetailDDC.selectedItem.value = DummyData.getSchoolStatus.firstWhereOrNull((item) => item.title == ascSectionA.schoolDetail);
    if(schoolStatusDetailDDC.selectedItem.value?.id == '2') {
      schoolCLoseDurationDDC.selectedItem.value = DummyData.getDurationClose.firstWhereOrNull((item) => item.title == ascSectionA.schoolDuration);
      schoolReasonCloseDDC.selectedItem.value = DummyData.getMajorReasonClose.firstWhereOrNull((item) => item.title == ascSectionA.majorReason);
    }
    isBranchSchoolDDC.selectedItem.value = DummyData.getYesNoChoices.firstWhereOrNull((item) => item.title == ascSectionA.isBranchSchool);
    isCampusSchoolDDC.selectedItem.value = DummyData.getYesNoChoices.firstWhereOrNull((item) => item.title == ascSectionA.isCampusSchool);

    // Populate multi-select checkboxes with existing data
    visibleLocationMSC.selectItemsFromTitles(ascSectionA.visibleLocation);
    locationMSC.selectItemsFromTitles(ascSectionA.location);
    schoolLocatedMSC.selectItemsFromTitles(ascSectionA.schoolLocation);
    levelMSC.selectItemsFromTitles(ascSectionA.level);
    genderMSC.selectItemsFromTitles(ascSectionA.gender);
    shiftMSC.selectItemsFromTitles(ascSectionA.shift);
    isClusterHubSchoolMSC.selectItemsFromTitles(ascSectionA.isClusterHubSchool);
    isAdoptedSchoolMSC.selectItemsFromTitles(ascSectionA.isAdoptedSchool);
    isCHTGazzetedOfficerMSC.selectItemsFromTitles(ascSectionA.chtGazzetedOfficer);
    whoIsSchoolAdopterMSC.selectItemsFromTitles(ascSectionA.whoIsAdopted);
    whoIsSchoolAdopterMSC.otherTFController.controller.text= ascSectionA.whoIsAdoptedOtherSpecify;

    // Populate adjacent schools
    adjacentSchools.clear();
    for (var school in ascSectionA.adjacentSchools) {
      AdjacentSchoolModel adjacentSchoolModel = AdjacentSchoolModel(
        id: school.id,
        semisCode: school.semisCode,
        schoolName: school.schoolName,
        type: school.type,
        distance: school.distance,
      );
      adjacentSchoolModel.semisCodeTFM.controller.text = school.semisCode;
      adjacentSchoolModel.schoolNameTFM.controller.text = school.schoolName;
      adjacentSchoolModel.typeDDC.selectedItem.value = adjacentSchoolModel.typeDDC.items.firstWhereOrNull((item) => item.title == school.type);
      adjacentSchoolModel.distanceTFM.controller.text = school.distance;
      adjacentSchools.add(adjacentSchoolModel);
    }

  }


  Future<int> saveToLocalDB(AscSectionAModel generalInfo) async {
    int giIdId = await AscSectionAFloorService().saveOrUpdateASCSectionA(gi: generalInfo);
    return giIdId;
  }

  void removeFocus() {
    visitDateTFM.removeFocus;
    yearTFM.removeFocus;
    latitudeTFM.removeFocus;
    longitudeTFM.removeFocus;
    clusterCodeTFM.removeFocus;
    schoolNamePrefixTFM.removeFocus;
    yearOfEstablishmentTFM.removeFocus;
    phoneTFM.removeFocus;
    presentAddressTFM.removeFocus;
    nationalAssemblyTFM.removeFocus;
    provincialAssemblyTFM.removeFocus;
    noOfSEFSchoolTFM.removeFocus;
    noOfPrivateSchoolTFM.removeFocus;
    semisMainGateTFM.removeFocus;
    noOfMergeSchoolTFM.removeFocus;
    noOfFeedersTFM.removeFocus;
    nameOfCHTTFM.removeFocus;
    nameOfAdopterTFM.removeFocus;
    numberOfAdopterTFM.removeFocus;
    whoIsSchoolAdopterMSC.otherTFController.removeFocus;
  }

}