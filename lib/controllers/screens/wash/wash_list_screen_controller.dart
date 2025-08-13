import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/local_db/services/wash/wash_floor_service.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/log.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class WashListScreenController extends GetxController{
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RxList<WashSurveyModel> washSurveys = RxList();
  RxBool isDataLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    var washResponse = await WashFloorService().fetchAllWashList();
    if(washResponse is List<WashSurveyModel>){
      washSurveys.value = washResponse;
    }
    isDataLoading.value = false;
  }


  Future<void> onTapItem(WashSurveyModel item, String action) async {
    if(action == 'view'){
      Log.debug(item.toString(), tag: 'WASH_DATA');
      // Get.toNamed(kSurveyViewDetailScreenRoute,arguments: item);
    } else if(action == 'edit'){
      Get.toNamed(kWashSurveyMainScreenRoute,arguments: [item.id,item.currentSectionId]);
    } else if(action == 'delete') {
      CustomDialogs().showAwesomeConfirmationDialog('Are you sure you want to delete this record ?', onOkBtnPressed: (){
        WashFloorService().deleteWashById(item.id??-1);
        fetchData();
      });
    }
  }


}