/// Created By: Amjad Jamali Created on 13-Aug-2025
/// Modified By: Bilawal Mehmood on 14-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constants.dart';

class SelectTypeOfASCScreenController extends GetxController{

  RxBool isListing = Get.arguments ?? false.obs;

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  void onModuleTypeSelected(String type) {
    final String kASCRoute = isListing.value ? kASCListScreenRoute : kASCMainScreenRoute;
    if (type == "Add New\nASC Form") {
      Get.toNamed(kASCRoute);
    }
  }

}