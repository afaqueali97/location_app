/// Created By: Amjad Jamali Created on 13-Aug-2025
/// Modified By: Bilawal Mehmood on 14-Aug-2025
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/user_session.dart';

import '../../controllers/screens/select_type_of_asc_screen_controller.dart';

class SelectTypeOfASCScreen extends GetView<SelectTypeOfASCScreenController> {
  const SelectTypeOfASCScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "ASC Form",
      scaffoldKey: controller.scaffoldKey,
      horizontalPadding: 20,
      body: _getBody(),
    );
  }

  Widget _getBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Text(
          'ASC Form',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kPrimaryDarkColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Select the type of ASC Form you want to create or manage.',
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
              title: "Add New\nASC Form",
              icon: Icons.house_outlined,
              onTap:()=> controller.onModuleTypeSelected("Add New\nASC Form"),
              enabled: UserSession.userModel.value.hasASCModulePermission,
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



