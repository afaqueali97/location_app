import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/text_filter.dart';
import 'package:rsu_mobile/models/user_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/user_session.dart';
import 'package:rsu_mobile/web_services/user_services.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class LoginScreenController extends GetxController{

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  TextFieldManager usernameTFM = TextFieldManager('Username', hint: 'Enter Email ID or Mobile No.', filter: TextFilter.email);
  TextFieldManager passwordTFM = TextFieldManager('Password',hint: 'Enter Password', filter: TextFilter.password);
  RxBool rememberMe = false.obs;
  RxBool obscureText = false.obs;



  void onSignInPressed() async {
    if(usernameTFM.validate() & passwordTFM.validate()){
      ProgressDialog().showDialog();
      UserModel user = await UserService().loginUser(username: usernameTFM.text, password: passwordTFM.text);
      ProgressDialog().dismissDialog();
      if(user.responseMessage == 'Success') {
        if (user.isEnumerator) {
          user.isRemembered = rememberMe.value;
          UserSession().createSession(user: user);
          Get.offNamed(kDashboardScreenRoute);
        } else {
          CustomDialogs().showDialog('Permission Denied', "${user.role} can't login to App", DialogType.error);
        }
      } else {
        CustomDialogs().showDialog('Alert', user.responseMessage, DialogType.error);
      }
    }
  }


  bool removeFocus(){
    return usernameTFM.removeFocus || passwordTFM.removeFocus;
  }

  void onBackPressed(){
    CustomDialogs().showAwesomeConfirmationDialog("Are you sure you want to exit?",onOkBtnPressed: ()=>exit(0));
  }


  Future<void> onTapForgotPassword() async {
    usernameTFM.controller.text = 'mobileuser@gmail.com';
    passwordTFM.controller.text = 'P@ssword123';
    await Future.delayed(Duration(seconds: 1));
    onSignInPressed();
    // Get.toNamed(kForgetPasswordScreenRoute);
  }
}