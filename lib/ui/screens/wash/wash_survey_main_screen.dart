import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_survey_main_screen_controller.dart';
import 'package:rsu_mobile/ui/screens/wash/wash_info_section.dart';
import 'package:rsu_mobile/ui/screens/wash/wash_sanitation_section.dart';
import 'package:rsu_mobile/ui/screens/wash/wash_water_section.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/ui/widgets/custom_steps_widget.dart';
import 'package:rsu_mobile/ui/widgets/general_button.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/user_session.dart';



/// Created By: Amjad Jamali Created on 13-Aug-2025
class WashSurveyMainScreen extends GetView<WashSurveyMainScreenController> {
  const WashSurveyMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: 'Wash Survey',
      hideAppbar: true,
      hideBottomNavbar: true,
      gestureDetectorOnTap: controller.removeFocus,
      onNotificationListener: (n){
        if(n is UserScrollNotification){
          controller.removeFocus();
        }
        return true;
      },
      scaffoldKey: controller.scaffoldKey,
      onWillPop: controller.onBackPressed,
      onBackButtonPressed: controller.onBackPressed,
      body: Obx(()=> Column(
        children: [
          SizedBox(height: 4),

          CustomStepsWidget(
            currentStep: controller.currentSection.value,
            totalSteps: controller.sections,
            horizontalMargin: 8,
            verticalMargin: 0,

          ),
          Divider(height: 1),



          Expanded(child: SingleChildScrollView(
            controller: controller.scrollController,
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: _getCurrentSection(),
          )),

          Divider(height: 1),
          SizedBox(height: 8),

          Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: _getButtons()),

        ],
      ),
      ),

    );
  }

  Widget _getButtons(){
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if(controller.currentSection.value > 0)
          GeneralButton(
            text: 'Prev',
            onPressed: controller.onTapPrevious,
            fontSize: 12,
            height: 38,
            color: kPrimaryYellowColor,
            width: 85,
            icon: Icons.keyboard_arrow_left,
            radiusRight: 10,
            marginHorizontal: 2,
          ),

        Spacer(),
        Obx(()=>GeneralButton(
          text: "Save Progress",
          // text: "Save & Close",
          onPressed: UserSession.isDataChanged.isTrue ? controller.onTapSave : null,
          fontSize: 12,
          height: 38,
          // color: kGreenColor,
          width: 100,
          // icon: Icons.save,
          radiusRight: 10,
          marginHorizontal: 2,
        )),

        GeneralButton(
          text: controller.currentSection.value==controller.sections.length-1 ? "Submit" : "Next",
          onPressed: UserSession.isDataChanged.isFalse && controller.nextBtnEnable.value ? controller.onTapNext : null,
          fontSize: 12,
          height: 38,
          width: 85,
          color: kButtonGreyColor,
          suffixIcon: Icons.keyboard_arrow_right,
          radiusLeft: 10,
        ),

        // ElevatedButton(
        //   onPressed: controller.onTapNext,
        //   style: ElevatedButton.styleFrom(
        //     backgroundColor: Colors.deepPurple,
        //   ),
        //   child: Text(controller.currentSection.value==controller.sections.length-1 ? "Submit" : "Save & Next", style: TextStyle(color: kWhiteColor)),
        // ),
      ],
    );
  }


  Widget _getCurrentSection(){
    switch(controller.currentSection.value){
      case 0: return WashInfoSection(controller: controller.infoController);
      case 1: return WashWaterSection(controller: controller.waterController);
      case 2: return WashSanitationSection(controller: controller.sanitationController);
      default:
        return Text('Survey${controller.sections[controller.currentSection.value].id}Section is Not Created');
    }
  }

}



/*

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paidar_app/controllers/screens/survey/wash_survey_main_screen_controller.dart';
import 'package:paidar_app/controllers/widgets/text_field_manager.dart';
import 'package:paidar_app/ui/widgets/general_text_field.dart';
import 'package:paidar_app/ui/widgets/section_card.dart';
import 'package:paidar_app/utils/colors.dart';
import 'package:paidar_app/utils/constants.dart';


/*Created By: Amjad Jamali on 05-Aug-2023*/
class SurveyMainScreen extends GetView<SurveyMainScreenController> {
  const SurveyMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        key: controller.scaffoldKey,
        body: Container(
          width: Get.width,
          height: Get.height,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          // decoration: const BoxDecoration(
          //   color: kPrimaryColor,
          // ),
          child: SectionCard(currentIndex: 3, totalSections: 13, title: "EDUCATION (for age 6 and above) ",
            content: GeneralTextField(tfManager: TextFieldManager('Full Name')),
            onNext: controller.onTapNext,
            onBack: controller.onTapPreviews,
          ),
        ),
      ),
    );
  }
}

* */
