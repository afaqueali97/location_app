import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/common_code.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class StepProgressIndicator extends StatelessWidget {
  final int currentStep;
  final List<ItemModel> totalSteps;

  const StepProgressIndicator({super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {

    return EasyStepper(
            internalPadding: 2,
            activeStep: currentStep,
            activeStepBackgroundColor: kPrimaryYellowColor,
            finishedStepBackgroundColor: kBlueArrowColor,
            lineStyle: LineStyle(
              lineType: LineType.normal,
              activeLineColor: kLightGreyColor,
              lineThickness: 2,
              unreachedLineColor: kLightGreyColor,
              finishedLineColor: kGreenArrowColor,
            ),
            stepAnimationDuration: const Duration(seconds: 1),
            showLoadingAnimation: true,
            stepRadius: 20,
            showStepBorder: false,
            steps: [
              for(int i=0; i<totalSteps.length; i++)
                EasyStep(
                    customStep: _customStep(totalSteps[i], isCompleted: currentStep>i),
                    customTitle: Text(totalSteps[i].id, style: TextStyle(fontSize: 11,
                        fontWeight: currentStep==i? FontWeight.w600:FontWeight.w400, color: currentStep==i? kBlueArrowColor : null), textAlign: TextAlign.center,),
                ),
            ],

      );
    }




  Widget _customStep(ItemModel step, {bool isCompleted = false} ) {
    return GestureDetector(
      onTap: ()=>CommonCode().showToast(message: '${step.title}${step.subtitle.isNotEmpty ? ' ${step.subtitle}' : ''}'),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color:isCompleted?  kGreenColor : kCardColor,
            // color: isCompleted? null : kFieldShadowColor
        ),
        child: isCompleted ? Icon(Icons.check, color: kWhiteColor) :
        Text(
          step.id,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: kBlackColor,
          ),
        ),
      ),
    );
  }

}
