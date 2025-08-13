import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/utils/colors.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final String screenName;
  final double appBarHeight;
  final Function? onBackButtonPress;

  const CustomAppbar({
    super.key,
    required this.screenName,
    required this.scaffoldKey,
    required this.onBackButtonPress,
    required this.appBarHeight,
  });

  @override
  Widget build(BuildContext context) {
    bool showMenuButton  = screenName != 'Dashboard';
    bool showBackButton  = screenName != 'Dashboard';

    return Container(
      margin: EdgeInsets.only(left: 20,right: 20),
      child: SafeArea(
        child: AppBar(
          centerTitle: true,
          backgroundColor: kAppbarColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          actions: [
            showMenuButton ? IconButton(
              onPressed: (){
                scaffoldKey.currentState!.openEndDrawer();
                FocusScope.of(context).requestFocus(FocusNode());
              },
              icon: Image.asset(
                'assets/icons/menu-new.png',
                width: 22, height: 22,
              ),
            ) : const SizedBox(),
          ],
          leading: showBackButton ? IconButton(
            onPressed: (){
              if(onBackButtonPress != null){
                onBackButtonPress!();
              }else{
                Get.back();
              }
            },
            icon: Image.asset(
              'assets/icons/back_icon.png',
              width: 22, height: 22,
            ),
          ) : null,
          title: Text(
            screenName,
            style: TextStyle(fontSize: 18),
          ),
          // actionsIconTheme: const IconThemeData(),
          // bottom: bottomSheet,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}
