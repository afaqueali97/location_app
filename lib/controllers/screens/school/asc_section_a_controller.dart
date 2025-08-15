import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/local_db/services/school/gi_floor_service.dart';
import 'package:rsu_mobile/models/school_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import '../../../local_db/services/metadata/metadata_floor_service.dart';
import '../../../models/asc_form/asc_section_a_model.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/dummy_data.dart';
import '../../../utils/text_filter.dart';
import '../../../web_services/general_service.dart';
import '../../widgets/text_field_manager.dart';

class ASCSectionAController {

  // TFM for General Info Section
  final TextFieldManager visitDateTFM = TextFieldManager('Form Filling / Visit Date and Time');
  final TextFieldManager yearTFM = TextFieldManager('Year', length: 7);
  final TextFieldManager coordinatesTFM = TextFieldManager('Coordinates', mandatory: false);
  final TextFieldManager clusterCodeTFM = TextFieldManager('Cluster Code', filter: TextFilter.number, length: 5, mandatory: false);
  final TextFieldManager schoolNamePrefixTFM = TextFieldManager('School Name with Prefix as per SEMIS Record', filter: TextFilter.name, mandatory: false);
  final TextFieldManager yearOfEstablishmentTFM = TextFieldManager('Year of Establishment', filter: TextFilter.number, length: 4, mandatory: false);
  final TextFieldManager phoneTFM = TextFieldManager('Phone', filter: TextFilter.mobile);
  final TextFieldManager presentAddressTFM = TextFieldManager('Present Address', mandatory: false);
  final TextFieldManager nationalAssemblyTFM = TextFieldManager('National Assembly(NA)',filter: TextFilter.number, mandatory: false,length: 3);
  final TextFieldManager provincialAssemblyTFM = TextFieldManager('Provincial Assembly(PS)',filter: TextFilter.number, mandatory: false, length: 3);
  final TextFieldManager noOfSEFSchoolTFM = TextFieldManager('No. of SEF School(s)', mandatory: false, filter: TextFilter.number, length: 2);
  final TextFieldManager noOfPrivateSchoolTFM = TextFieldManager('No. of Private School(s)', mandatory: false, filter: TextFilter.number, length: 2);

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

  // Multi-select-checkbox Controllers
  final MultiSelectionCheckboxController visibleLocationMSC = MultiSelectionCheckboxController(title: 'Valid 9 Digit SEMIS code Displayed on Main Gate or Visible Location?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController locationMSC = MultiSelectionCheckboxController(title: 'Location', items: RxList(DummyData.getLocation), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController schoolLocatedMSC = MultiSelectionCheckboxController(title: 'School located in which area', items: RxList(DummyData.getSchoolLocated), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController levelMSC = MultiSelectionCheckboxController(title: 'Level', items: RxList(DummyData.getLevel), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController genderMSC = MultiSelectionCheckboxController(title: 'Gender / Category', items: RxList(DummyData.getGenders), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController shiftMSC = MultiSelectionCheckboxController(title: 'Shift', items: RxList(DummyData.getShift), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController schoolStatusDetailMSC = MultiSelectionCheckboxController(title: 'Status Detail', items: RxList(DummyData.getSchoolStatus), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isBranchSchoolMSC = MultiSelectionCheckboxController(title: 'Is this Branch School ?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isCampusSchoolMSC = MultiSelectionCheckboxController(title: 'Is this a Campus School?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isClusterHubSchoolMSC = MultiSelectionCheckboxController(title: 'Is This a Cluster Hub School?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);
  final MultiSelectionCheckboxController isAdoptedSchoolMSC = MultiSelectionCheckboxController(title: 'Is this an adopted School?', items: RxList(DummyData.getYesNoChoices), selectedItems: RxList(), maxSelection: 1);


  AscSectionAModel generalInfoModel = AscSectionAModel();
  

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
     if(schoolModel.semisCode!=null){
       coordinatesTFM.controller.text = '${schoolModel.gpsCoordinateslatitude}, ${schoolModel.gpsCoordinateslongitude}';
       clusterCodeTFM.controller.text = schoolModel.clusterCode ?? '';
       schoolNamePrefixTFM.controller.text = schoolModel.schoolName ?? '';
       presentAddressTFM.controller.text = schoolModel.address ?? '';
       ucDDC.selectedItem.value = schoolModel.unionCouncil != null ? ucDDC.items.firstWhereOrNull((item) => item.title == schoolModel.unionCouncil) : null;
       districtDDC.selectedItem.value = schoolModel.district != null ? districtDDC.items.firstWhereOrNull((item) => item.title == schoolModel.district) : null;
       talukaDDC.selectedItem.value = schoolModel.taluka != null ? talukaDDC.items.firstWhereOrNull((item) => item.title == schoolModel.taluka) : null;
       regionDDC.selectedItem.value = schoolModel.division != null ? regionDDC.items.firstWhereOrNull((item) => item.title == schoolModel.division) : null;
       levelMSC.selectItemsFromTitles(schoolModel.level ?? '');
       shiftMSC.selectItemsFromTitles(schoolModel.shift ?? '');
       schoolAdministrationDDC.selectedItem.value = schoolModel.schoolAdministration != null ? schoolAdministrationDDC.items.firstWhereOrNull((item) => item.id == schoolModel.schoolAdministration) : null;
       schoolStatusDetailMSC.selectItemsFromTitles(schoolModel.status ?? '');
       genderMSC.selectItemsFromTitles(schoolModel.gender ?? '');
     }else{
         clearSchoolSemisCodeData();
     }
    }
  }

  void clearSchoolSemisCodeData(){
    coordinatesTFM.controller.clear();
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
        ..coordinates = coordinatesTFM.controller.text
        ..semisCode = semisCodeDDC.selectedItem.value?.id ?? ''
        ..clusterCode = clusterCodeTFM.controller.text
        ..schoolNamePrefix = schoolNamePrefixTFM.controller.text
        ..yearOfEstablishment = yearOfEstablishmentTFM.controller.text
        ..phone = phoneTFM.controller.text
        ..presentAddress = presentAddressTFM.controller.text
        ..district = districtDDC.selectedItem.value?.id ?? ''
        ..taluka = talukaDDC.selectedItem.value?.id ?? ''
        ..uc = ucDDC.selectedItem.value?.id ?? ''
        ..deh = dehDDC.selectedItem.value?.id ?? ''
        ..tappa = tappaDDC.selectedItem.value?.id ?? ''
        ..region = regionDDC.selectedItem.value?.id ?? ''
        ..village = villageDDC.selectedItem.value?.id ?? ''
        ..schoolAdministration = schoolAdministrationDDC.selectedItem.value?.id ?? ''
        ..nationalAssembly = nationalAssemblyTFM.controller.text
        ..provincialAssembly = provincialAssemblyTFM.controller.text
        ..visibleLocation = visibleLocationMSC.allSelectedItemTitles
        ..location = locationMSC.allSelectedItemTitles
        ..schoolLocation = schoolLocatedMSC.allSelectedItemTitles
        ..level = levelMSC.allSelectedItemTitles
        ..gender = genderMSC.allSelectedItemTitles
        ..shift = shiftMSC.allSelectedItemTitles
        ..schoolDetail = schoolStatusDetailMSC.allSelectedItemTitles
        ..isBranchSchool = isBranchSchoolMSC.allSelectedItemTitles
        ..isCampusSchool = isCampusSchoolMSC.allSelectedItemTitles
        ..isClusterHubSchool = isClusterHubSchoolMSC.allSelectedItemTitles
        ..isAdoptedSchool = isAdoptedSchoolMSC.allSelectedItemTitles
        ..noOfSEFSchool = noOfSEFSchoolTFM.controller.text
        ..noOfPrivateSchool = noOfPrivateSchoolTFM.controller.text;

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
    isValid &= schoolStatusDetailMSC.validate();
    isValid &= isBranchSchoolMSC.validate();
    isValid &= isCampusSchoolMSC.validate();
    isValid &= isClusterHubSchoolMSC.validate();
    isValid &= isAdoptedSchoolMSC.validate();
    isValid &= noOfSEFSchoolTFM.validate();
    isValid &= noOfPrivateSchoolTFM.validate();


    return isValid;
  }

  void populateGeneralInfoData(AscSectionAModel ascSectionA) async{
    generalInfoModel = ascSectionA;
    visitDateTFM.controller.text = ascSectionA.visitDate;
    yearTFM.controller.text = ascSectionA.year;
    coordinatesTFM.controller.text = ascSectionA.coordinates;
    clusterCodeTFM.controller.text = ascSectionA.clusterCode;
    schoolNamePrefixTFM.controller.text = ascSectionA.schoolNamePrefix;
    yearOfEstablishmentTFM.controller.text = ascSectionA.yearOfEstablishment;
    phoneTFM.controller.text = ascSectionA.phone;
    presentAddressTFM.controller.text = ascSectionA.presentAddress;
    nationalAssemblyTFM.controller.text = ascSectionA.nationalAssembly;
    provincialAssemblyTFM.controller.text = ascSectionA.provincialAssembly;
    noOfSEFSchoolTFM.controller.text = ascSectionA.noOfSEFSchool;
    noOfPrivateSchoolTFM.controller.text = ascSectionA.noOfPrivateSchool;

    // Set the date format
    // visitDateTFM.controller.text = DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(ascSectionA.visitDate));
    yearTFM.controller.text = ascSectionA.year;

    // Populate dropdowns with existing data
    districtDDC.selectedItem.value = districtDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.district);
    talukaDDC.selectedItem.value = talukaDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.taluka);
    ucDDC.selectedItem.value = ucDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.uc);
    dehDDC.selectedItem.value = dehDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.deh);
    tappaDDC.selectedItem.value = tappaDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.tappa);
    regionDDC.selectedItem.value = regionDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.region);
    villageDDC.selectedItem.value = villageDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.village);
    schoolAdministrationDDC.selectedItem.value = schoolAdministrationDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.schoolAdministration);
    semisCodeDDC.selectedItem.value = semisCodeDDC.items.firstWhereOrNull((item) => item.id == ascSectionA.semisCode);

    // Populate multi-select checkboxes with existing data
    visibleLocationMSC.selectItemsFromTitles(ascSectionA.visibleLocation);
    locationMSC.selectItemsFromTitles(ascSectionA.location);
    schoolLocatedMSC.selectItemsFromTitles(ascSectionA.schoolLocation);
    levelMSC.selectItemsFromTitles(ascSectionA.level);
    genderMSC.selectItemsFromTitles(ascSectionA.gender);
    shiftMSC.selectItemsFromTitles(ascSectionA.shift);
    schoolStatusDetailMSC.selectItemsFromTitles(ascSectionA.schoolDetail);
    isBranchSchoolMSC.selectItemsFromTitles(ascSectionA.isBranchSchool);
    isCampusSchoolMSC.selectItemsFromTitles(ascSectionA.isCampusSchool);
    isClusterHubSchoolMSC.selectItemsFromTitles(ascSectionA.isClusterHubSchool);
    isAdoptedSchoolMSC.selectItemsFromTitles(ascSectionA.isAdoptedSchool);


  }


  Future<int> saveToLocalDB(AscSectionAModel generalInfo) async {
    int giIdId = await GIFloorService().saveOrUpdateGI(gi: generalInfo);
    return giIdId;
  }

  void removeFocus() {
    visitDateTFM.removeFocus;
    yearTFM.removeFocus;
    coordinatesTFM.removeFocus;
    clusterCodeTFM.removeFocus;
    schoolNamePrefixTFM.removeFocus;
    yearOfEstablishmentTFM.removeFocus;
    phoneTFM.removeFocus;
    presentAddressTFM.removeFocus;
    nationalAssemblyTFM.removeFocus;
    provincialAssemblyTFM.removeFocus;
    noOfSEFSchoolTFM.removeFocus;
    noOfPrivateSchoolTFM.removeFocus;
  }

}