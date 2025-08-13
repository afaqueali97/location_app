/// Created By: Amjad Jamali Created on 13-Aug-2025

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/local_db/services/metadata/metadata_floor_service.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_info_floor_service.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import 'package:rsu_mobile/ui/widgets/dropdown_controller.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/text_filter.dart';
import 'package:rsu_mobile/web_services/general_service.dart';



class WashInfoSectionController {

  final TextFieldManager timeOfInterviewTFM = TextFieldManager('Date and Time of Survey');
  final TextFieldManager nameOfRespondentTFM = TextFieldManager('Name of Respondent', filter: TextFilter.name);
  final TextFieldManager contactOfRespondentTFM = TextFieldManager('Contact of Respondent', filter: TextFilter.mobile);
  final TextFieldManager cnicOfRespondentTFM = TextFieldManager('CNIC of Respondent', filter: TextFilter.cnic);
  final DropdownController roleOfRespondentDDC = DropdownController(title: 'Role of Respondent', items: RxList(DummyData.getInterviewResults));

  final DropdownController districtDDC = DropdownController(title: 'District', items: RxList([]));
  final DropdownController talukaDDC = DropdownController(title: 'Taluka', items: RxList([]));
  final DropdownController ucDDC = DropdownController(title: 'UC', items: RxList([]));
  final DropdownController dehDDC = DropdownController(title: 'Deh', items: RxList([]));
  final DropdownController missionDDC = DropdownController(title: 'Mission', items: RxList([]));
  final DropdownController villageDDC = DropdownController(title: 'Village', items: RxList([]));

  WashInfoModel infoModel = WashInfoModel();

  WashInfoSectionController(){
    timeOfInterviewTFM.controller.text = DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.now());
  }


  Future<void> loadLocationData() async {
    districtDDC.items.value = await GeneralService().getDistrictList();
  }

  void onDistrictChanged(dynamic selectedItem) async {
    talukaDDC.selectedItem.value = null;
    ucDDC.selectedItem.value = null;
    dehDDC.selectedItem.value = null;
    missionDDC.selectedItem.value = null;
    villageDDC.selectedItem.value = null;
    talukaDDC.items.value= await MetadataFloorService().getTalukaByDistrictId(districtId: selectedItem.id);
  }

  void onTalukaChanged(dynamic selectedItem) async {
    ucDDC.selectedItem.value = null;
    dehDDC.selectedItem.value = null;
    missionDDC.selectedItem.value = null;
    villageDDC.selectedItem.value = null;
    ucDDC.items.value = await MetadataFloorService().getUCListByTalukaId(talukaId: selectedItem.id);
  }

  void onUCChanged(dynamic selectedItem) async {
    missionDDC.selectedItem.value = null;
    dehDDC.selectedItem.value = null;
    villageDDC.selectedItem.value = null;
    dehDDC.items.value = await MetadataFloorService().getDehListByUcId(ucId: selectedItem.id);
  }

  void onDehChanged(dynamic selectedItem) async {
    villageDDC.selectedItem.value = null;
    missionDDC.selectedItem.value = null;
    villageDDC.items.value = await MetadataFloorService().getVillageListByDehId(dehId: selectedItem.id);
    missionDDC.items.value= DummyData().generateMissionItems(selectedItem.title);
  }


  Future<WashInfoModel> onSubmitPressed({required int washId}) async{
    removeFocus();
    if (validateWashInfoSection()) {
       infoModel
        ..washId = washId
        ..district = districtDDC.selectedItem.value?.title ?? ''
        ..districtId = districtDDC.selectedItem.value?.id ?? ''
        ..taluka = talukaDDC.selectedItem.value?.title ?? ''
        ..talukaId = talukaDDC.selectedItem.value?.id ?? ''
        ..uc = ucDDC.selectedItem.value?.title ?? ''
        ..ucId = ucDDC.selectedItem.value?.id ?? ''
        ..deh = dehDDC.selectedItem.value?.title ?? ''
        ..dehId = dehDDC.selectedItem.value?.id ?? ''
        ..village = villageDDC.selectedItem.value?.title ?? ''
        ..villageId = villageDDC.selectedItem.value?.id ?? ''
        ..mission = missionDDC.selectedItem.value?.id ?? ''
        ..timeOfInterview = timeOfInterviewTFM.controller.text
        ..roleOfRespondent = roleOfRespondentDDC.selectedItem.value?.title ?? ''
        ..respondentName = nameOfRespondentTFM.text
        ..contactOfRespondent = contactOfRespondentTFM.text
        ..cnicOfRespondent = cnicOfRespondentTFM.text;

       infoModel.roleOfRespondent = roleOfRespondentDDC.selectedItem.value?.title ?? '';
       if (infoModel.roleOfRespondent == 'Others') {
         infoModel.otherRole = roleOfRespondentDDC.otherTFController.text;
       }
       infoModel.id = await saveToLocalDB(washId, infoModel);
       return infoModel;
      }
    return WashInfoModel();
  }

  bool validateWashInfoSection() {
    bool isValid = true;

    isValid &= nameOfRespondentTFM.validate();
    isValid &= contactOfRespondentTFM.validate();
    isValid &= cnicOfRespondentTFM.validate();
    isValid &= roleOfRespondentDDC.validate();

    isValid &= districtDDC.validate();
    isValid &= talukaDDC.validate();
    isValid &= ucDDC.validate();
    isValid &= dehDDC.validate();
    isValid &= missionDDC.validate();
    isValid &= villageDDC.validate();
    return isValid;
  }

  void populateInfoData(WashInfoModel inModel) async{
    infoModel = inModel;
    timeOfInterviewTFM.controller.text = DateFormat('dd-MM-yyyy hh:mm a').format(
        DateFormat("dd-MM-yyyy hh:mm a").parse(infoModel.timeOfInterview));
    nameOfRespondentTFM.controller.text = infoModel.respondentName;
    contactOfRespondentTFM.controller.text = infoModel.contactOfRespondent.toString();
    cnicOfRespondentTFM.controller.text = infoModel.cnicOfRespondent;

    roleOfRespondentDDC.items.value = DummyData.getInterviewResults;
    roleOfRespondentDDC.selectedItem.value = roleOfRespondentDDC.items.firstWhereOrNull((item) => item.title == infoModel.roleOfRespondent);
    if (roleOfRespondentDDC.isOtherSpecifySelected) {
      roleOfRespondentDDC.otherTFController.controller.text = infoModel.otherRole;
    } else {
      roleOfRespondentDDC.otherTFController.controller.text = '';
    }
    // Populate metadata with existing data
    districtDDC.items.value = await GeneralService().getDistrictList();
    districtDDC.selectedItem.value = districtDDC.items.firstWhereOrNull((item) => item.id == infoModel.districtId);
    talukaDDC.items.value = await GeneralService().getTalukaList(districtId: infoModel.districtId);
    talukaDDC.selectedItem.value = talukaDDC.items.firstWhereOrNull((item) => item.id == infoModel.talukaId);
    ucDDC.items.value = await GeneralService().getUCList(tehsilId: infoModel.talukaId);
    ucDDC.selectedItem.value = ucDDC.items.firstWhereOrNull((item) => item.id == infoModel.ucId);
    dehDDC.items.value = await GeneralService().getDehList(ucId: infoModel.ucId);
    dehDDC.selectedItem.value = dehDDC.items.firstWhereOrNull((item) => item.id == infoModel.dehId);
    if(dehDDC.selectedItem.value != null) {
      missionDDC.items.value = DummyData().generateMissionItems(dehDDC.selectedItem.value.title);
      missionDDC.selectedItem.value = missionDDC.items.firstWhereOrNull((item) => item.id == infoModel.mission);
    }
    villageDDC.items.value = await GeneralService().getVillageList(dehId: infoModel.dehId);
    villageDDC.selectedItem.value = villageDDC.items.firstWhereOrNull((item) => item.id == infoModel.villageId);


    }


  Future<int> saveToLocalDB(int washId, WashInfoModel washInfo) async {
      int washInfoId = await WashInfoFloorService().saveOrUpdateWashInfo(washInfo: washInfo);
      return washInfoId;
  }

  void removeFocus() {
      nameOfRespondentTFM.removeFocus;
      contactOfRespondentTFM.removeFocus;
      cnicOfRespondentTFM.removeFocus;
      roleOfRespondentDDC.otherTFController.removeFocus;
  }

}