/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constants.dart';

class SelectTypeOfSurveyScreenController extends GetxController{

  RxBool isListing = Get.arguments ?? false.obs;

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void onSurveyTypeSelected(String type) {
    final String kSurveyRoute = isListing.value ? kSurveyListScreenRoute : kSurveyMainScreenRoute;
    final String kWashRoute = isListing.value ? kWashListScreenRoute : kWashSurveyMainScreenRoute;
    if (type == "Household\nSurvey") {
      Get.toNamed(kSurveyRoute);
    } else if (type == "WASH\nSurvey") {
      Get.toNamed(kWashRoute);
    }
  }

}