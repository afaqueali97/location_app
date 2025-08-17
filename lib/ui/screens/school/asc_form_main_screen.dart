import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_main_screen_controller.dart';
import 'package:rsu_mobile/ui/screens/school/asc_section_c.dart';
import 'package:rsu_mobile/ui/screens/school/asc_section_a.dart';
import 'package:rsu_mobile/ui/screens/school/asc_section_d.dart';
import 'package:rsu_mobile/ui/screens/school/asc_section_e.dart';

import '../../../utils/colors.dart';
import '../../../utils/user_session.dart';
import '../../widgets/custom_scaffold.dart';
import '../../widgets/custom_steps_widget.dart';
import '../../widgets/general_button.dart';
import 'asc_section_b.dart';
import 'asc_section_f.dart';
import 'asc_section_g.dart';
import 'asc_section_h.dart';
import 'asc_section_i.dart';

/// Created By: Bilawal Created on 14-Aug-2025
class ASCFormMainScreen extends GetView<ASCFormMainScreenController> {
  const ASCFormMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: 'ASC Form',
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
          onPressed: /*UserSession.isDataChanged.isFalse && controller.nextBtnEnable.value ?*/ controller.onTapNext /*: null*/,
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

 //TODO: Create Sections for each section
  Widget _getCurrentSection(){
    switch(controller.currentSection.value){
      case 0: return ASCSectionA(controller: controller.ascSectionAController);
      case 1: return AscSectionB(controller: controller.ascSectionBController);
      case 2: return ASCSectionC(controller: controller.ascSectionCController);
      case 3: return AscSectionD(controller: controller.ascSectionDController);
      case 4: return AscSectionE(controller: controller.ascSectionEController);
      case 6: return AscSectionG(controller: controller.ascSectionGController);
      case 5: return AscSectionF(controller: controller.ascSectionFController);
      case 7: return AscSectionH(controller: controller.ascSectionHController);
      case 8: return AscSectionI(controller: controller.ascSectionIController);
      default:
        return Text('ASC ${controller.sections[controller.currentSection.value].id} Section is Not Created');
    }
  }

}