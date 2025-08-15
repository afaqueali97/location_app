import 'package:get/get.dart';
import 'package:rsu_mobile/ui/screens/school/asc_form_list_screen.dart';
import 'package:rsu_mobile/routes/screen_bindings.dart';
import 'package:rsu_mobile/ui/screens/dashboard_screen.dart';
import 'package:rsu_mobile/ui/screens/login_screen.dart';
import 'package:rsu_mobile/ui/screens/notification_screen.dart';
import 'package:rsu_mobile/ui/screens/profile_screen.dart';
import 'package:rsu_mobile/ui/screens/school/asc_form_main_screen.dart';
import 'package:rsu_mobile/ui/screens/school/asc_view_details_screen.dart';
import 'package:rsu_mobile/ui/screens/select_module_type_screen.dart';
import 'package:rsu_mobile/ui/screens/select_type_of_asc_screen.dart';
import 'package:rsu_mobile/ui/screens/splash_screen.dart';
import 'package:rsu_mobile/ui/screens/survey_success_screen.dart';
import 'package:rsu_mobile/ui/screens/sync_metadata_screen.dart';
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
        name: kSelectModuleTypeScreenRoute,
        page: () => const SelectModuleTypeScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kSelectTypeOfASCScreenRoute,
        page: () => const SelectTypeOfASCScreen(),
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

      GetPage(
        name: kSurveySuccessScreenRoute,
        page: () => SurveySuccessScreen(),
        binding: ScreensBindings(),
      ),

      // ==========<ASC ROUTES>========= //

      GetPage(
        name: kASCMainScreenRoute,
        page: () => const ASCFormMainScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kASCListScreenRoute,
        page: () => const ASCFormListScreen(),
        binding: ScreensBindings(),
      ),
      GetPage(
        name: kASCViewDetailScreenRoute,
        page: () => const AscViewDetailsScreen(),
        binding: ScreensBindings(),
      ),


    ];
  }
}
