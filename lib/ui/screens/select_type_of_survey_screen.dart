/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/select_type_of_survey_screen_controller.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/user_session.dart';

class SelectTypeOfSurveyScreen extends GetView<SelectTypeOfSurveyScreenController> {
  const SelectTypeOfSurveyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "Select Survey Type",
      scaffoldKey: controller.scaffoldKey,
      body: _getBody(),
    );
  }

  Widget _getBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Text(
          'Choose Survey Type',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kPrimaryDarkColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Please select the type of survey you want to ${controller.isListing.value ? "see list" : "conduct"}',
          style: TextStyle(
            fontSize: 16,
            color: kGreyColor,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSurveyCard(
              title: "Household\nSurvey",
              icon: Icons.house_outlined,
              onTap:()=> controller.onSurveyTypeSelected("Household\nSurvey"),
              enabled: UserSession.userModel.value.hasCreateHouseholdPermission,
            ),
            _buildSurveyCard(
              title: "WASH\nSurvey",
              icon: Icons.wash_outlined,
              onTap:()=> controller.onSurveyTypeSelected("WASH\nSurvey"),
              enabled: UserSession.userModel.value.hasCreateWashSanitationPermission || UserSession.userModel.value.hasCreateWashWaterPermission,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSurveyCard({required String title,required IconData icon, required VoidCallback onTap, bool enabled = true}) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: Get.width*.4,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: kWhiteColor,
          boxShadow: [
            BoxShadow(
              color: kCardShadowColor,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(enabled ? icon : Icons.lock, color: enabled ? kPrimaryDarkColor : kGreyColor, size: 36),
            SizedBox(height: 20,),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: enabled ? kPrimaryColor : kGreyColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}



