import 'package:get/get.dart';
import 'package:rsu_mobile/utils/constants.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class BottomNavigationController extends GetxController{

  RxInt selectedIndex=0.obs;
  bool isFlowOut = false;

  Future<void> onItemSelected(int index) async {
    if(selectedIndex.value == index) return;
    selectedIndex.value = index;
    if(index == 0){
      Get.offAllNamed(kDashboardScreenRoute);
    }else if(index == 1){
      await Get.offNamedUntil(kSelectTypeOfSurveyScreenRoute, (route) => route.isFirst,arguments: true.obs);
    } else if(index == 3){
      await Get.offNamedUntil(kNotificationScreenRoute, (route) => route.isFirst);
    } else if(index == 4){
      await Get.offNamedUntil(kProfileScreenRoute, (route) => route.isFirst);
    }
    selectedIndex.value = 0;
  }



}
