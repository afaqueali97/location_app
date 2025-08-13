import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_info_section_controller.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_sanitation_section_controller.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_water_section_controller.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_floor_service.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import 'package:rsu_mobile/utils/common_code.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/log.dart';
import 'package:rsu_mobile/utils/user_session.dart';
import 'package:rsu_mobile/web_services/general_service.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class WashSurveyMainScreenController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  WashInfoSectionController infoController = WashInfoSectionController();
  WashWaterSectionController waterController = WashWaterSectionController();
  WashSanitationSectionController sanitationController = WashSanitationSectionController();

  RxInt currentSection = 0.obs;

  List<ItemModel> sections = DummyData.getWashSurveySections;

  WashSurveyModel washSurvey = WashSurveyModel();
  RxBool nextBtnEnable = false.obs;

  ScrollController scrollController = ScrollController();

  @override
  void onInit() async{
    final districts = await GeneralService().getDistrictList();
    infoController.districtDDC.items.value = [...districts];
    if (Get.arguments != null && Get.arguments is List) {
      await resumeProgress(washId: Get.arguments[0], sectionIndex: Get.arguments[1]);
    }
    UserSession.isDataChanged.value = false;
    super.onInit();
  }


  Future<void> initializeLocalDb() async {
    if(washSurvey.id == null){
      int washId = await WashFloorService().createEmptyWashAndReturnId();
      washSurvey.saveWashIdToAllNestedModels = washId;
    }else if(washSurvey.id! >= 0) {
      washSurvey.saveWashIdToAllNestedModels = washSurvey.id!;
    }
  }

  void onTapNext() async {
    if (currentSection.value < sections.length - 1) {
      currentSection++;
      nextBtnEnable.value = washSurvey.currentSectionId > currentSection.value;
      populateSections(currentSection.value);
      _scrollToTop();
    } else if (currentSection.value == sections.length - 1) {
      Get.offAllNamed(kSurveySuccessScreenRoute);
    }
  }

  void onTapSave() async {
    if (await validateCurrentSection()) {
      if(washSurvey.currentSectionId < currentSection.value + 1 && currentSection.value < sections.length-1) {
        washSurvey.currentSectionId = currentSection.value + 1; //this is because it will go to the next section on resume
      }
      await WashFloorService().updateWashInDatabase(washSurvey);
      nextBtnEnable.value = true;
      UserSession.isDataChanged.value = false;
      CommonCode().showToast(message: "Progress of '${sections[currentSection.value]}' Saved Successfully");
    }
  }

  void onTapPrevious() {

    if(currentSection.value > 0){
      currentSection--;
      nextBtnEnable.value = currentSection.value < washSurvey.currentSectionId;
      UserSession.isDataChanged.value = false;
      populateSections(currentSection.value);
      _scrollToTop();
    }
  }

  Future<void> _scrollToTop() async {
    try {
      scrollController.animateTo(0, duration: Duration(seconds: 1), curve: Curves.easeInOut);
    }catch(_){}
  }

  Future<void> resumeProgress({required int washId, required int sectionIndex}) async {
    if(sectionIndex !=-1){
      washSurvey = await WashFloorService().getWashById(washId: washId);
      Log.debug('washSurvey: ${washSurvey.toJson()}', tag: "WASH_CONTROLLER");

      currentSection.value = washSurvey.currentSectionId;
      populateSections(washSurvey.currentSectionId);
    }
  }

  void populateSections(int sectionIndex) {

    final populateFunctions = <void Function()>[
      () => infoController.populateInfoData(washSurvey.info),
      () => waterController.populateInfoData(washSurvey.water),
      () => sanitationController.populateInfoData(washSurvey.sanitation),
    ];
    if (sectionIndex >= 0 && sectionIndex < populateFunctions.length) {
      populateFunctions[sectionIndex]();
    }
  }




  Future<bool> validateCurrentSection() async{
    switch(currentSection.value){
      case 0:
        await initializeLocalDb();
        washSurvey.info = await infoController.onSubmitPressed(washId: washSurvey.id??0); if(washSurvey.info.isEmpty) return false;
      case 1: washSurvey.water = await waterController.onSubmitPressed(washId: washSurvey.id??0);if(washSurvey.water.isEmpty) return false;
      case 2: washSurvey.sanitation = await sanitationController.onSubmitPressed(washId: washSurvey.id??0);if(washSurvey.sanitation.isEmpty) return false;
    }
    return true;
  }

  void saveSurveyAndShowDialog() async {
    // String response = await SurveyFloorService().saveSurveyWithRelations(surveyModel);
    // if(response.contains("Saved")){
    //   CustomDialogs().showDialog("Success", "Survey Saved Successfully", DialogType.success);
    //   Get.toNamed(kDashboardScreenRoute);
    // }else if(response.contains('Exception')){
    //   CustomDialogs().showDialog("Warning", response, DialogType.warning);
    // }
  }

  void onBackPressed() {
    if (UserSession.isDataChanged.value) {
      CustomDialogs().showAwesomeConfirmationDialog('Are you sure you want to skip Survey ?', onOkBtnPressed: () => Get.back());
    } else {
      Get.back();
    }
  }


  void removeFocus(){
    switch(currentSection.value){
      case 0: infoController.removeFocus(); break;
      case 1: waterController.removeFocus(); break;
      case 2: sanitationController.removeFocus(); break;
    }

  }


}
