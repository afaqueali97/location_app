import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/general_button.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/constants.dart';

/*
  Last Modified: Amjad Ali on 28-July-2025
* */
class SurveySuccessScreen extends StatelessWidget {
  const SurveySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Container(
          width: Get.width,
          height: Get.height,
          alignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            // mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset("assets/images/survey_success.png",width: 175,),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline,size: 32),
                  Text(" Thank You!",style: TextStyle(fontSize: 28)),
                ],
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: FittedBox(child: Text("Your survey has been submitted successfully",style: TextStyle(color: kTextHintColor, fontSize: 16))),
              ),
              SizedBox(height: 50),
              GeneralButton(onPressed: () {Get.offAllNamed(kDashboardScreenRoute);},icon: CupertinoIcons.house_fill,width: Get.width*0.5,text: "Back to Home",),
            ],
          ),
        ),
      ),
    );
  }
}
