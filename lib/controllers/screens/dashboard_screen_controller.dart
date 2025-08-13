import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/models/survey_stats_model.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/user_session.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class DashboardScreenController extends GetxController{
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  Rx<SurveyStatsModel> stats = SurveyStatsModel.error('').obs;

  @override
  void onInit() {
    super.onInit();
    checkSyncData();
    fetchData();
  }

  void checkSyncData()async{
     if (!(await UserSession().getDataSyncStatus(key: UserSession.keyAllDataSynced))) {
      Get.offAllNamed(kSyncScreenRoute);
     }
  }

  Future<void> fetchData() async {

    stats.value = SurveyStatsModel.fromJson({})
      ..today='15'
      ..weekly='26'
      ..monthly='59'
    ..monthlyWiseData = [
      ItemModel('12',  'Jan'),
      ItemModel('23',  'Feb'),
      ItemModel('29', 'Mar'),
      ItemModel('25', 'Apr'),
      ItemModel('32', 'May'),
      ItemModel('21', 'Jun'),
    ]
    ;
  }



  Future<void> onTap(String title) async {
    if(title == "Start Survey"){
      Get.toNamed(kSurveyMainScreenRoute);
    }else if(title == "View Surveys"){
      Get.toNamed(kSurveyListScreenRoute);
    }
  }

} 