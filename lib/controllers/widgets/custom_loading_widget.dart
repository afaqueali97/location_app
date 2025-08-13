import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/utils/colors.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomLoadingWidget extends StatelessWidget {

  final bool isDataLoading;
  final bool isListEmpty;

  const CustomLoadingWidget(this.isDataLoading, this.isListEmpty, {super.key});


  @override
  Widget build(BuildContext context) {
    return isDataLoading ? Padding(
        padding: EdgeInsets.only(top: isListEmpty ? Get.height*0.3 : 10),
        child: Center(child: SizedBox(width: isListEmpty ? null : 20, height: isListEmpty ? null : 20, child: const CircularProgressIndicator(color: kPrimaryColor,strokeWidth: 2)))
    ) : Visibility(
      visible: isListEmpty,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.only(top: Get.height*0.3),
        child: Column(
          children: [
            Image.asset('assets/icons/empty-list.png', width: 120, color: kCardShadowColor),
            const Text('No Data Found!', style: TextStyle(fontSize: 22, color: kCardShadowColor, fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }


}
