/// Created By: Amjad Jamali Created on 13-Aug-2025
/// Modified By: Bilawal Mehmood on 14-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/select_main_type_of_module_screen_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/user_session.dart';

class SelectMainTypeOfModuleScreen extends GetView<SelectMainTypeOfModuleScreenController> {
  const SelectMainTypeOfModuleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "Select Module Type",
      scaffoldKey: controller.scaffoldKey,
      body: _getBody(),
    );
  }

  Widget _getBody() {
    return Container(
      height: Get.height-180,
      width: Get.width,
      decoration: BoxDecoration(
          gradient: LinearGradient(colors: [kBlueLightColor,kYellowLightColor],begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderRadius: BorderRadius.all(Radius.circular(25))
      ),
      margin: EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choose Action',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: kPrimaryDarkColor,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Please select the Action you want to perform',
            style: TextStyle(
              fontSize: 16,
              color: kGreyColor,
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Column(
              children: [
                _buildSurveyCard(
                  title: "ASC Module",
                  onTap: () => Get.toNamed(kSelectTypeOfASCScreenRoute),
                  enabled: UserSession.userModel.value.hasASCModulePermission,
                ),
                SizedBox(height: 20,),
                _buildSurveyCard(
                  title: "Flood Module",
                  onTap: () {},
                  enabled: UserSession.userModel.value.hasFloodModulePermission,
                ),
                SizedBox(height: 20,),
                _buildSurveyCard(
                  title: "GSP Module",
                  onTap: () {},
                  enabled: UserSession.userModel.value.hasGSPModulePermission,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSurveyCard({required String title, required VoidCallback onTap, bool enabled=true}) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: kWhiteColor,
          boxShadow: [
            BoxShadow(
              color: kLightGreyColor,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: enabled ? kPrimaryColor : kGreyColor,
              ),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            enabled ? Icon(Icons.arrow_forward) : Icon(Icons.lock,color: kGreyColor,),
          ],
        ),
      ),
    );
  }
}



