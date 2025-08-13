import 'package:get/get.dart';
import 'package:rsu_mobile/routes/screen_bindings.dart';
import 'package:rsu_mobile/ui/screens/dashboard_screen.dart';
import 'package:rsu_mobile/ui/screens/login_screen.dart';
import 'package:rsu_mobile/ui/screens/notification_screen.dart';
import 'package:rsu_mobile/ui/screens/profile_screen.dart';
import 'package:rsu_mobile/ui/screens/select_main_type_of_survey_screen.dart';
import 'package:rsu_mobile/ui/screens/select_type_of_survey_screen.dart';
import 'package:rsu_mobile/ui/screens/splash_screen.dart';
import 'package:rsu_mobile/ui/screens/sync_metadata_screen.dart';
import 'package:rsu_mobile/ui/screens/wash/wash_list_screen.dart';
import 'package:rsu_mobile/ui/screens/wash/wash_survey_main_screen.dart' show WashSurveyMainScreen;
import 'package:rsu_mobile/ui/screens/wash/wash_type_screen.dart';

import '../utils/constants.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025

class RouteManagement {
  static List<GetPage> getPages() {
    // const duration = Duration(milliseconds: 500);
    return [
      GetPage(
        name: kSplashScreenRoute,
        page: () => const SplashScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kSyncScreenRoute,
        page: () => const SyncMetaDataScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(name: kLoginScreenRoute,
          page: ()=> const LoginScreen(),
          binding: ScreensBindings()
      ),
      GetPage(
        name: kDashboardScreenRoute,
        page: () => const DashboardScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kSelectMainTypeOfSurveyScreenRoute,
        page: () => const SelectMainTypeOfSurveyScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kSelectTypeOfSurveyScreenRoute,
        page: () => const SelectTypeOfSurveyScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kProfileScreenRoute,
        page: () => ProfileScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kNotificationScreenRoute,
        page: () => NotificationScreen(),
        binding: ScreensBindings(),
      ),


      // ==========<WASH ROUTES>========= //
      GetPage(
        name: kSelectWashTypeScreenRoute,
        page: () => const WashTypeScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kWashSurveyMainScreenRoute,
        page: () => const WashSurveyMainScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kWashListScreenRoute,
        page: () => const WashListScreen(),
        binding: ScreensBindings(),
      ),

    ];
  }
}
