
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/login_screen_controller.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/ui/widgets/general_button.dart';
import 'package:rsu_mobile/utils/text_filter.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class LoginScreen extends GetView<LoginScreenController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (b,d)=> controller.onBackPressed(),
      child: NotificationListener(
        onNotification: (d){
          if(d is UserScrollNotification) {
            controller.removeFocus();
            return true;
          }
          return false;
        },
        child: GestureDetector(
          onTap: controller.removeFocus,
          child: Scaffold(key: controller.scaffoldKey,
            // backgroundColor: kWhiteColor,
            resizeToAvoidBottomInset: true,
            body: _getBody(),
            extendBody: true,
          ),
        ),
      ),
    );
  }

  Widget _getBody(){
    return SingleChildScrollView(
      physics: RangeMaintainingScrollPhysics(),
      child: Container(
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/login_bg.png'),fit: BoxFit.fill),
        ),
        child: Container(
          margin: EdgeInsets.only(top: Get.height*0.176),
          padding: EdgeInsets.only(top: 27, left: 20),
          child: Container(
            padding: EdgeInsets.only(left: 28, right: 28, top: 50),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Login',
                    style: TextStyle(
                      fontSize: 36,
                      color:kPrimaryColor,
                    ),
                  ),
                  SizedBox(height: Get.height*0.05),
                  _buildTextField(controller.usernameTFM),
                  _buildTextField(controller.passwordTFM),

                  Row(
                    children: [
                      Obx(()=> SizedBox(
                        width: 32,
                        child: Checkbox(
                          // splashRadius: 40,
                          // inactiveColor: kGreyColor,
                          activeColor: kPrimaryColor,
                          value: controller.rememberMe.value,
                          onChanged: (_) => controller.rememberMe.toggle(),
                        ),
                      )),
                      const Text('Remember me',style: TextStyle(fontSize: 14,color: kPrimaryColor,fontWeight: FontWeight.w400),),
                      const Spacer(),
                      GestureDetector(
                          onTap: controller.onTapForgotPassword,
                          child: const Text('Forgot Password',style: TextStyle(fontSize: 14,color: kPrimaryColor, letterSpacing:0,fontWeight: FontWeight.bold, decoration: TextDecoration.underline))),
                    ],
                  ),

                  const SizedBox(height: 45),
                  GeneralButton(
                    onPressed: controller.onSignInPressed,
                    text: 'Sign In',
                    color: kPrimaryYellowColor,
                    height: 40,
                  ),

                ],
              ),
          ),
        ),
      ),
    );
  }

}





Widget _buildTextField(TextFieldManager tfm) {

  RxBool obscureText = RxBool(false);


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: tfm.fieldName,
            style: const TextStyle(
              color: kTextColor,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
            children: [
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: Colors.red),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Obx(()=> TextField(
            controller: tfm.controller,
            obscureText: obscureText.value && tfm.filter == TextFilter.password ? true : false,
            focusNode: tfm.focusNode,
            keyboardType: TextInputType.emailAddress,
            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
            onChanged: (_)=>tfm.validate(),
            decoration: InputDecoration(
              hintText: tfm.hint,
              hintStyle: TextStyle(color: kPrimaryColor.withAlpha(200), fontSize: 14),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: kPrimaryColor, width: 1),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: kPrimaryColor, width: 1.5),
              ),
              suffixIcon: tfm.filter == TextFilter.password ?
              IconButton(
                onPressed: () => obscureText.toggle(),
                icon: Icon(
                  obscureText.value
                      ? CupertinoIcons.eye_slash_fill
                      : CupertinoIcons.eye_fill,
                  color: kPrimaryColor.withAlpha(200),
                  size: 24,
                ),
              )
                  : null,
            ),
          ),
        ),

        Obx(()=> Visibility(
            visible: tfm.errorMessage.value.isNotEmpty,
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                tfm.errorMessage.value,
                style: const TextStyle(color: kRequiredRedColor, fontSize: 12),
              ),
            ),
          ),
        ),        const SizedBox(height: 16),
      ],
    );
  }
