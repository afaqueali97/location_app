import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/dashboard_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/login_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/notification_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/profile_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_main_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_view_details_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/select_main_type_of_module_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/splash_screen_controller.dart';
import 'package:rsu_mobile/controllers/screens/sync_metadata_screen_controller.dart';
import 'package:rsu_mobile/controllers/widgets/bottom_navigation_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_end_drawer_controller.dart';

import '../controllers/screens/school/asc_form_list_screen_controller.dart';
import '../controllers/screens/select_type_of_asc_screen_controller.dart';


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
    Get.lazyPut(() => BottomNavigationController());

    //ASC Survey Screen Controllers
    Get.lazyPut(() => SelectModuleTypeScreenController());
    Get.lazyPut(() => SelectTypeOfASCScreenController());
    Get.lazyPut(() => ASCFormMainScreenController());
    Get.lazyPut(() => ASCFormListScreenController());
    Get.lazyPut(() => AscViewDetailsScreenController());

  }

}
