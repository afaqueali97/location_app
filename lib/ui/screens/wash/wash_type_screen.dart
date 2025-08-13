/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/user_session.dart';

class WashTypeScreen extends StatelessWidget {
  const WashTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "Select Survey Type",
      scaffoldKey: GlobalKey<ScaffoldState>(),
      body: _getBody(),
    );
  }

  Widget _getBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Text(
          'Choose Wash Survey Type',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kPrimaryDarkColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Please select the type of Wash Survey you want to conduct',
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
              title: "WATER",
              icon: Icons.water_drop_outlined,
              enabled: UserSession.userModel.value.hasCreateWashWaterPermission,
            ),
            SizedBox(width: 24),
            _buildSurveyCard(
              title: "SANITATION",
              icon: Icons.sanitizer_outlined,
              enabled: UserSession.userModel.value.hasCreateWashSanitationPermission,
            ),
          ],
        ),

        SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSurveyCard(
              title: "BOTH",
              subtitle: "(WATER + SANITATION)",
              icon: Icons.water_damage_outlined,
              enabled: UserSession.userModel.value.hasCreateWashWaterPermission && UserSession.userModel.value.hasCreateWashSanitationPermission,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSurveyCard({required String title, String subtitle='', required IconData icon, bool enabled = true}) {
    return Expanded(
      child: GestureDetector(
        onTap: enabled ? () => Get.offNamed(kWashSurveyMainScreenRoute, arguments: title.toLowerCase()) : null,
        child: Container(
          // width: Get.width*.4,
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
              SizedBox(height: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: enabled ? kPrimaryColor : kGreyColor,
                ),
                textAlign: TextAlign.center,
              ),
              if(subtitle.isNotEmpty)
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color:(enabled ? kPrimaryColor : kGreyColor).withAlpha(200),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}



