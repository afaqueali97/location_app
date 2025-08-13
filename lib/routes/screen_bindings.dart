import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/dashboard_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/login_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/notification_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/profile_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/select_main_type_of_survey_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/select_type_of_survey_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/splash_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/sync_metadata_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_list_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_survey_main_screen_controller.dart';
import 'package:rsu_mobile/controllers/widgets/bottom_navigation_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_end_drawer_controller.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class ScreensBindings extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut(() => SplashScreenController());
    Get.lazyPut(() => SyncMetaDataScreenController());
    Get.lazyPut(() => LoginScreenController());
    Get.lazyPut(() => DashboardScreenController());
    Get.lazyPut(() => ProfileScreenController());
    Get.lazyPut(() => NotificationScreenController());
    Get.lazyPut(() => CustomEndDrawerController());

    //Household Survey Screen Controllers
    Get.lazyPut(() => SelectMainTypeOfSurveyScreenController());
    Get.lazyPut(() => SelectTypeOfSurveyScreenController());
    Get.lazyPut(() => BottomNavigationController());

    //Wash Survey Screen Controllers
    Get.lazyPut(() => WashSurveyMainScreenController());
    Get.lazyPut(() => WashListScreenController());

  }

}
