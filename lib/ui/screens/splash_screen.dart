import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/splash_screen_controller.dart';
import 'package:rsu_mobile/utils/colors.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class SplashScreen extends GetView<SplashScreenController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: controller.onScreenTap,
        child: Scaffold(
          key: controller.scaffoldKey,
          body: Container(
            width: Get.width,
            height: Get.height,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: const BoxDecoration(
              color: kPrimaryColor,
              image: DecorationImage(image: AssetImage('assets/images/splash_bg.png'), fit: BoxFit.fill)
            ),
            // child: Column(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     const Spacer(),
            //         Image.asset(
            //           'assets/images/gos_logo.png',
            //           width: Get.width * 0.25,
            //           fit: BoxFit.fill,
            //           color: kWhiteColor,
            //         ),
            //         const SizedBox(height: 32),
            //         const Text(
            //           kAppFullName,
            //           style: TextStyle(
            //             fontWeight: FontWeight.w600,
            //             fontSize: 18,
            //             letterSpacing: 1,
            //             height: 1.2,
            //             color: kWhiteColor,
            //           ),
            //           textAlign: TextAlign.center,
            //         ),
            //         const Text(
            //           "Government of Sindh",
            //           style: TextStyle(
            //             color: kWhiteColor,
            //             fontWeight: FontWeight.w400,
            //             letterSpacing: 1.4,
            //             fontSize: 18,
            //           ),
            //         ),
            //     const SizedBox(height: 40,),
            //     const SizedBox(height: 60,),
            //
            //     const Spacer(),
            //     const FittedBox(
            //       fit: BoxFit.fitWidth,
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: [
            //           Text("Designed & Developed by:  ",
            //             style: TextStyle(
            //               color: kGreyColor,
            //               letterSpacing: -01,
            //               fontSize: 20,
            //               height: 2,
            //             ),
            //             textAlign: TextAlign.center,
            //           ),
            //           SizedBox(width: 5),
            //           Text("Sapphire Consulting Services",
            //             style: TextStyle(
            //               fontWeight: FontWeight.w600,
            //               letterSpacing: -01,
            //               fontSize: 22,
            //               color: kLightGreyColor,
            //               height: 2,
            //             ),
            //             textAlign: TextAlign.center,
            //           ),
            //         ],
            //       ),
            //     ),
            //   ],
            // ),
          ),
        ),
      ),
    );
  }
}
