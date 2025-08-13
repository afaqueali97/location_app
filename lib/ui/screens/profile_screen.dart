import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rsu_mobile/controllers/screens/profile_screen_controller.dart';
import 'package:rsu_mobile/ui/widgets/general_button.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/user_session.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class ProfileScreen extends GetView<ProfileScreenController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      body: _getBody(),
    );
  }

  Widget _getBody() {

    return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: Get.height * 0.35,
                width: Get.width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [kPrimaryAccentColor, kPrimaryDarkColor],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: kWhiteColor, width: 3),
                      ),
                      child: CircleAvatar(
                        radius: Get.height * 0.07,
                        backgroundColor: kTextLabelGreyColor,
                        child: Icon(Icons.person,size: Get.height*0.14,color: kLightGreyColor),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      UserSession.userModel.value.name,
                      style: GoogleFonts.roboto(color: kLightGreyColor, fontSize: 27),
                    ),
                    Text(
                      UserSession.userModel.value.role,
                      style: TextStyle(color: kWhiteColor.withAlpha(120)),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: -20,
                left: 0,
                right: 0,
                child: Center(
                  child: GeneralButton(
                    onPressed: () => Get.back(),
                    text: " Back to Home ",
                    width: Get.width*0.4,
                    height: 40,
                    fontSize: 13,
                    color: kPrimaryYellowColor,
                    icon: CupertinoIcons.house_fill,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            height: Get.height*0.65-22,
            padding: EdgeInsets.only(left: 20, top: 30, right: 20),
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Account Info",
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: 28,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  SizedBox(height: 20,),
                  customCard(UserSession.userModel.value.name, CupertinoIcons.person, "Name"),
                  // SizedBox(height: 15,),
                  customCard(UserSession.userModel.value.mobile, Icons.phone_in_talk_sharp, "Mobile Number"),
                  // SizedBox(height: 15,),
                  customCard(UserSession.userModel.value.email, Icons.email_outlined, "Email"),
                  // SizedBox(height: 15,),
                  customCard(UserSession.userModel.value.address, CupertinoIcons.house, "Address"),
                ],
              ),
            ),
          ),
        ],
      );
  }
}

Widget customCard(String data, IconData icon, String label,){
  return Column(
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 8),
          CircleAvatar(backgroundColor: kCardColor,radius: 25, child: Icon(icon,color: kPrimaryColor,),),
          SizedBox(width: 20),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: label,
                  style: GoogleFonts.roboto(
                    color: kPrimaryColor,
                    fontSize: 17,
                  ),
                ),
                TextSpan(
                  text: "\n$data",
                  style: GoogleFonts.roboto(
                    color: kTextHintColor,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      Divider(color: kGreyColor.withAlpha(60),height: 36,),
    ],
  );
}
