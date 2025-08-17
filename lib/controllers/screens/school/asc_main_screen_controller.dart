import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_b_controller.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_d_controller.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_e_controller.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_c_controller.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_f_controller.dart';
import 'package:rsu_mobile/local_db/services/school/asc_floor_service.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_d_model.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_e_model.dart';
import 'package:rsu_mobile/models/asc_model.dart';

import '../../../models/item_model.dart';
import '../../../ui/widgets/custom_dialogs.dart';
import '../../../utils/common_code.dart';
import '../../../utils/constants.dart';
import '../../../utils/dummy_data.dart';
import '../../../utils/log.dart';
import '../../../utils/user_session.dart';
import 'asc_section_g_controller.dart';
import 'asc_section_h_controller.dart';
import 'asc_section_a_controller.dart';
import 'asc_section_i_controller.dart';

class ASCFormMainScreenController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //TODO: Initialize your section controllers here
  ASCSectionAController ascSectionAController = ASCSectionAController();
  AscSectionBController ascSectionBController = AscSectionBController();
  AscSectionCController ascSectionCController = AscSectionCController();
  AscSectionDController ascSectionDController = AscSectionDController();
  AscSectionEController ascSectionEController = AscSectionEController();
  AscSectionFController ascSectionFController = AscSectionFController();
  AscSectionGController ascSectionGController = AscSectionGController();
  AscSectionHController ascSectionHController = AscSectionHController();
  AscSectionIController ascSectionIController = AscSectionIController();

  RxInt currentSection = 0.obs;

  List<ItemModel> sections = DummyData.getASCSections;

  ASCModel ascForm = ASCModel();
  RxBool nextBtnEnable = false.obs;

  ScrollController scrollController = ScrollController();

  @override
  void onInit() async{
    // final districts = await GeneralService().getDistrictList();
    // generalInfoController.districtDDC.items.value = [...districts];
    if (Get.arguments != null && Get.arguments is List) {
      await resumeProgress(ascId: Get.arguments[0], sectionIndex: Get.arguments[1]);
    }
    // ascForm.currentSectionId = 1;
    // currentSection.value = 1;
    UserSession.isDataChanged.value = false;
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    ascSectionAController.loadLocationData();
  }


  Future<void> initializeLocalDb() async {
    if(ascForm.id == null){
      int ascId = await ASCFloorService().createEmptyASCAndReturnId();
      ascForm.saveASCIdToAllNestedModels = ascId;
    }else if(ascForm.id! >= 0) {
      ascForm.saveASCIdToAllNestedModels = ascForm.id!;
    }
  }

  void onTapNext() async {
    if (currentSection.value < sections.length - 1) {
      currentSection++;
      nextBtnEnable.value = ascForm.currentSectionId > currentSection.value;
      populateSections(currentSection.value);
      _scrollToTop();
    } else if (currentSection.value == sections.length - 1) {
      Get.offAllNamed(kSurveySuccessScreenRoute);
    }
  }

  void onTapSave() async {
    if (await validateCurrentSection()) {
      if(ascForm.currentSectionId < currentSection.value + 1 && currentSection.value < sections.length-1) {
        ascForm.currentSectionId = currentSection.value + 1; //this is because it will go to the next section on resume
      }
      await ASCFloorService().updateASCInDatabase(ascForm);
      nextBtnEnable.value = true;
      UserSession.isDataChanged.value = false;
      CommonCode().showToast(message: "Progress of '${sections[currentSection.value]}' Saved Successfully");
    }
  }

  void onTapPrevious() {

    if(currentSection.value > 0){
      currentSection--;
      nextBtnEnable.value = currentSection.value < ascForm.currentSectionId;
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

  Future<void> resumeProgress({required int ascId, required int sectionIndex}) async {
    if(sectionIndex !=-1){
      ascForm = await ASCFloorService().getASCById(ascId: ascId);
      Log.debug('ascSurvey: ${ascForm.toJson()}', tag: "ASC_CONTROLLER");

      currentSection.value = ascForm.currentSectionId;
      populateSections(ascForm.currentSectionId);
    }
  }

  //TODO: Populate the section data based on the sectionIndex
  void populateSections(int sectionIndex) {
    final populateFunctions = <void Function()>[
      () => ascSectionAController.populateSectionAData(ascForm.ascSectionA),
      () => ascSectionBController.populateSectionBData(ascForm.ascSectionB),
      () => ascSectionCController.populateSectionCData(ascForm.sectionCModel),
      () => ascSectionDController.populateData(ascForm.ascSectionDModel),
      () => ascSectionEController.populateSectionE(ascForm.ascSectionEModel),
      () => ascSectionFController.populateSectionFData(ascForm.ascSectionF),
      () => ascSectionGController.populateSectionGData(ascForm.ascSectionG),
      () => ascSectionHController.populateGeneralInfoData(ascForm.sectionHModel),
      () => ascSectionIController.populateSectionIData(ascForm.ascSectionI),
    ];
    if (sectionIndex >= 0 && sectionIndex < populateFunctions.length) {
      populateFunctions[sectionIndex]();
    }
  }



 //TODO: Validate the current section data
  Future<bool> validateCurrentSection() async{
    switch(currentSection.value){
      case 0:
        await initializeLocalDb();
        ascForm.ascSectionA = await ascSectionAController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.ascSectionA.isEmpty) return false;
      case 1:
        ascForm.ascSectionB = await ascSectionBController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.ascSectionB.isEmpty) return false;
      case 2:
        ascForm.sectionCModel = await ascSectionCController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.sectionCModel.isEmpty) return false;
      case 3:
        AscSectionDModel d = await ascSectionDController.onSubmitPressed(ascId: ascForm.id??0);
        if(d.isEmpty) {
          return false;
        } else {
          ascForm.ascSectionDModel = d;
        }
      case 4:
        // await initializeLocalDb();
        AscSectionEModel e = await ascSectionEController.onSubmitPressed(ascId: ascForm.id??0);
        if(e.isEmpty) {
          return false;
        } else {
          ascForm.ascSectionEModel = e;
        }
      case 5:
        ascForm.ascSectionF = await ascSectionFController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.ascSectionF.isEmpty) return false;
      case 6:
        ascForm.ascSectionG = await ascSectionGController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.ascSectionG.isEmpty) return false;
      case 7:
        ascForm.sectionHModel = await ascSectionHController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.sectionHModel.isEmpty) return false;
      case 8:
        ascForm.ascSectionI = await ascSectionIController.onSubmitPressed(ascId: ascForm.id??0); if(ascForm.ascSectionI.isEmpty) return false;
    }
    return true;
  }

  void saveASCAndShowDialog() async {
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
      CustomDialogs().showAwesomeConfirmationDialog('Are you sure you want to skip ASC ?', onOkBtnPressed: () => Get.back());
    } else {
      Get.back();
    }
  }

  //TODO: Remove focus from all controllers
  void removeFocus(){
    switch(currentSection.value){
      case 0: ascSectionAController.removeFocus(); break;
      case 1: ascSectionBController.removeFocus(); break;
      case 2: ascSectionCController.removeFocus(); break;
      case 3: ascSectionDController.removeFocus(); break;
      case 4: ascSectionEController.removeFocus(); break;
      case 5: ascSectionFController.removeFocus(); break;
      case 6: ascSectionGController.removeFocus(); break;
      case 7: ascSectionHController.removeFocus(); break;
      case 8: ascSectionIController.removeFocus(); break;
    }

  }


}
