
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/user_session.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomEndDrawerController extends GetxController{

  Future<void> onTap(String title) async {
    Get.back();
    if(title == 'Logout'){
      CustomDialogs().showAwesomeConfirmationDialog("Are you sure you want to logout ?", onOkBtnPressed: () async {
        ProgressDialog().showDialog();
        bool isLoggedOut = await UserSession().logoutSession();
        if(isLoggedOut){
          UserSession().logoutSession();
        }
        ProgressDialog().dismissDialog();
      });
    } else if(title=="Today's Appointment" && Get.currentRoute != kLoginScreenRoute){
      // Get.offAllNamed(kAppointmentScreenRoute, predicate: (r)=>r.isFirst,);
    }
  }
}