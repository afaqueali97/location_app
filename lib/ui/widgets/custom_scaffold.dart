import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_bottom_navbar.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/ui/widgets/custom_app_bar.dart';
import 'package:rsu_mobile/ui/widgets/custom_end_drawer.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'custom_dialogs.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomScaffold extends StatefulWidget {

  final Widget body;
  final String className,screenName;
  final Function? onWillPop,
      gestureDetectorOnTap,
      onBackButtonPressed,
      gestureDetectorOnPanDown,
      onAddPressed,
      onNotificationListener;
  final Future<void> Function()? onRefresh;
  final ScrollController? scrollController;
  final double horizontalPadding;
  final GlobalKey<ScaffoldState> scaffoldKey;
  final double appBarHeight;
  final PreferredSize? bottomSheet;
  final bool hideAppbar;
  final bool hideBottomNavbar;


  const CustomScaffold({super.key,
    required this.className,
    required this.screenName,
    this.hideAppbar = false,
    this.hideBottomNavbar = false,
    this.onWillPop,
    this.onBackButtonPressed,
    this.gestureDetectorOnPanDown,
    this.gestureDetectorOnTap,
    this.onNotificationListener,
    this.onAddPressed,
    this.onRefresh,
    required this.scaffoldKey,
    required this.body,
    this.scrollController,
    this.horizontalPadding=20,
    this.appBarHeight = 70,
    this.bottomSheet,
  });

  @override
  _CustomScaffoldState createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold> {

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
        onWillPop: (){
          if(widget.className == "LoginScreen" || widget.className == "DashboardScreen"){
            // if(widget.scaffoldKey.currentState!.isDrawerOpen){
            //   Get.back();
            // }else {
              CustomDialogs().showAwesomeConfirmationDialog("Are you sure you want to exit?",onOkBtnPressed: ()=>exit(0));
            // }
            return Future.value(false);
          }else{
            if(widget.onWillPop!=null) {
              return widget.onWillPop!();
            } else {
              return Future.value(true);
            }
          }
        },
        child: GestureDetector(
          onTap: (){
            if(widget.gestureDetectorOnTap != null){
              widget.gestureDetectorOnTap!();
            }
          },
          onPanDown: (panDetails){
            if(widget.gestureDetectorOnPanDown!= null){
              widget.gestureDetectorOnPanDown!(panDetails);
            }
          },
          child: NotificationListener(
            onNotification: (notificationInfo){
              if(widget.onNotificationListener!=null) {
                return widget.onNotificationListener!(notificationInfo);
              } else {
                return false;
              }
            } ,
            child: Scaffold(
              backgroundColor: kWhiteColor,
              // extendBody: true,
              // resizeToAvoidBottomInset: false,
              key: widget.scaffoldKey,
              appBar: widget.hideAppbar ? null : CustomAppbar(screenName: widget.screenName, scaffoldKey: widget.scaffoldKey, appBarHeight: widget.appBarHeight, onBackButtonPress: widget.onBackButtonPressed),
              body: Stack(
              children: [
              widget.onRefresh != null
                  ? RefreshIndicator(
                  onRefresh: widget.onRefresh!,
                color: kPrimaryColor,
                child: ListView(
                  controller: widget.scrollController,
                    // physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(bottom:  widget.onAddPressed == null ? 16 : 64, left: widget.horizontalPadding, right: widget.horizontalPadding),
                  children: [
                    widget.body
                  ],
                ),
              ) : widget.screenName == "ASC Form" || widget.screenName == "ASC Details" || widget.className == "SelectTypeOfASCScreen" ? Padding(
                padding: EdgeInsets.only(bottom:  8, top: 32),
                child: widget.body,
              ) :SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(bottom:  widget.onAddPressed == null ? 16 : 64, left: widget.horizontalPadding, right: widget.horizontalPadding),
                child:widget.body,
              ),
              ]
              ),
              floatingActionButton: _getFloatingButton(),
              endDrawer: CustomEndDrawer(),
              bottomNavigationBar: widget.hideBottomNavbar ? null : CustomBottomNavBar(),
              floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            ) ,
          ),
        ));
  }

  Widget? _getFloatingButton(){
    if(widget.hideBottomNavbar) {
      return null;
    }
    else {
      return FloatingActionButton(
        onPressed: () {
          if (Get.currentRoute != kSelectModuleTypeScreenRoute) {
            Get.toNamed(kSelectModuleTypeScreenRoute);
          }else if(Get.currentRoute != kSelectTypeOfASCScreenRoute){
            Get.toNamed(kSelectTypeOfASCScreenRoute);
          }
        },
        backgroundColor: kPrimaryYellowColor,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: kWhiteColor, size: 32),
      );
    }
  }

}