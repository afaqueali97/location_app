import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/common_code.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomStepsWidget extends StatelessWidget {
  final int currentStep;
  final List<ItemModel> totalSteps;
  final double horizontalMargin;
  final double verticalMargin;
  final bool readOnly;
  final ScrollController _stepScrollController = ScrollController();
  final ScrollController _nameScrollController = ScrollController();
  final void Function(int)? onTapStep;

  CustomStepsWidget({super.key,
    required this.currentStep,
    required this.totalSteps,
    this.horizontalMargin = 0,
    this.verticalMargin = 8,
    this.readOnly = false,
    this.onTapStep,
  });

  @override
  Widget build(BuildContext context) {
    _scrollToSelectedIndex();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalMargin, vertical: verticalMargin),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: kLightGreyColor
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                controller: _nameScrollController,
                child: Row(
                  children: [
                    for(int i=0; i<totalSteps.length; i++)
                      _customStep1(i),
                  ],
                ),
              ),
            ),
          ),

          if(onTapStep == null)
          Padding(
            padding: EdgeInsets.only(top: 8),

            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              controller: _stepScrollController,
              child: Row(
                children: [
                  for(int i=0; i<totalSteps.length; i++)
                    _customStep2(i),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    }




  Widget _customStep1(int index){
    bool isSelected = currentStep==index;
    return GestureDetector(
      onTap: ()=> _onTapStep(index),
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.only(top:6, bottom: 6, left: 6, right: 8),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: isSelected ?  kWhiteColor : null,
          boxShadow: isSelected ? [BoxShadow(color: kCardShadowColor, blurRadius: 4, offset: Offset(1,4))] : null,
        ),
        child: Text(
          totalSteps[index].title,
          style: TextStyle(color: isSelected ?  kPrimaryColor : kGreyColor, fontSize: 12),
        ),
      ),
    );
  }


  Widget _customStep2(int index){
    bool isPending = currentStep < index;
    return Container(
      alignment: Alignment.center,
      width: 55,
      height: 75,
      margin: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isPending ? kLightGreyColor : kPrimaryColor,
        border: isPending ? Border.all(color: kFieldBorderColor) : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          currentStep > index ? Icon(CupertinoIcons.checkmark_alt, color: kWhiteColor, size: 36) :
          Text(
            totalSteps[index].id,
            style: TextStyle(color: currentStep == index ?  kWhiteColor : kGreyColor,
                fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(
            'Section',
            style: TextStyle(color: isPending ? kGreyColor: kWhiteColor, fontSize: 10),
          ),
        ],
      ),
    );
  }


  void _onTapStep(int index){
    ItemModel step = totalSteps[index];
    CommonCode().showToast(message: '${step.title}${step.subtitle.isNotEmpty ? ' ${step.subtitle}' : ''}');
    if(onTapStep!=null){
      onTapStep!(index);
    }

  }

  Future<void> _scrollToSelectedIndex() async {
    await Future.delayed(Duration(seconds: 1));
    try {
      double targetScrollOffset = currentStep * 67;
      double centerOffset = targetScrollOffset - Get.width / 2 + 67 / 2;
      _stepScrollController.animateTo(
        centerOffset.clamp(0, _stepScrollController.position.maxScrollExtent),
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      );

      double targetScrollOffset2 = currentStep * 130;
      double centerOffset2 = targetScrollOffset2 - Get.width / 2 + 67 / 2;
      _nameScrollController.animateTo(
        centerOffset2.clamp(0, _nameScrollController.position.maxScrollExtent),
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    }catch(_){}
  }


}
