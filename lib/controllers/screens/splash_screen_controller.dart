import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:rsu_mobile/models/version_check_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/user_session.dart';
import 'package:rsu_mobile/web_services/general_service.dart';
import 'package:url_launcher/url_launcher.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025

class SplashScreenController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  late Timer _timer;

  @override
  void onInit() {
    _timer = Timer(const Duration(seconds: 5), () {
      _screenNavigation();
    });
    // checkForUpdate();
    super.onInit();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _screenNavigation() async {
    // checkForUpdate();
    if(await UserSession().isUserLoggedIn()){
      if(UserSession.userModel.value.isEnumerator){
        Get.offAllNamed(kDashboardScreenRoute);
      }
    } else {
      Get.offAllNamed(kLoginScreenRoute);
    }
  }

  void onScreenTap() {
    _timer.cancel();
    _screenNavigation();
  }

  Future<void> checkForUpdate() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appVersion = packageInfo.version;
    VersionCheckModel latestVersion = await GeneralService().getVersionData();
    if (Platform.isAndroid && latestVersion.androidVersion.isNotEmpty) {
      String version = latestVersion.androidVersion;
      if (appVersion.compareTo(version).isNegative) {
        CustomDialogs().showAppUpdateDialog(
            "Update Available",
            "New version $version is available.\n${latestVersion.isNecessary?'It is Necessary to':'Please'} Update it.",
            features: latestVersion.whatsNew,
            dismissible: !(latestVersion.isNecessary),
            onOkBtnPressed:()=> openStore(packageInfo.packageName));
      }
    }
  }

  void openStore(String packageName) {
    launchUrl(
      Uri.parse("https://play.google.com/store/apps/details?id=$packageName"),
      mode: LaunchMode.externalNonBrowserApplication,
    );
  }


  /*void downloadChallan(){
    ChallanModel result = ChallanModel.name(
        id: '123',
        registrationNumber: "BAD-121",
        applicantName: "Abdul Salam",
        vehicleCategory: 'HTV TRUCK TRAILER',
        currentDate: DateTime.now().toString(),
        expiryDate: DateTime.now().add(const Duration(days: 5)).toString(),
        challanNo: '00003',
        challanType: 'renew',
        vehicleFee: '250',
        penaltyAmount: '550',
        totalAmount: '800',
        certificateName: '',
        divisionCode: 'KAR-008',
        district: 'Malir'
    );
    PdfGenerator().generateFeesVoucher(result);
  }*/

  /*void downloadToken(){
    FitnessCertificateModel result = FitnessCertificateModel.empty();
    result.slotTime = "1:00 AM - 2:00 AM";
    result.date = "10-10-2025";
    result.centerName = "Dummy";
    result.centerAddress = "Dummy";
    result.transporterName = "Dummy";
    result.registrationNumber = "Dummy";
    result.chassisNo = "Dummy";

    PdfGenerator().generateTokenPdf(result);
  }*/

}
