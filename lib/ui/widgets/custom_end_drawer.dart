
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/ui/widgets/custom_end_drawer_controller.dart';

import '../../utils/user_session.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomEndDrawer extends GetView<CustomEndDrawerController> {
  const CustomEndDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      backgroundColor: kPrimaryColor.withAlpha(220),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(right: 15, left: 18, top: 42, bottom: 10),
            child: Column(
              // mainAxisSize: MainAxisSize.max,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: () => {},
                    child: Container(
                      width: 72,
                      padding: const EdgeInsets.all(3),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(60),
                        boxShadow: const [
                          BoxShadow(
                              color: Color(0x44444444),
                              blurRadius: 1.5,
                              spreadRadius: 1.5)
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(60.0),
                        child: Image.asset(
                          "assets/images/gos_logo.png",
                          width: 70,
                          height: 70,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Obx(() => Text(
                  UserSession.userModel.value.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: kWhiteColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                )),
                Obx(() => Text(
                  UserSession.userModel.value.role,
                  style: TextStyle(
                    color: kWhiteColor.withAlpha(120),
                    fontSize: 13,
                  ),
                )),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only( top: 10, bottom: 10),
              decoration: const BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(36), topRight: Radius.circular(36)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                const SizedBox(height: 2),
                  if(UserSession.userModel.value.isEnumerator)...[
                    _getDrawerNavItem(title: "Planning", icon: Icons.edit_note, color: kGreyColor, enabled: UserSession.userModel.value.hasPlanningPermission),
                    const Divider(indent: 54),
                    _getDrawerNavItem(title: "Implementation", icon: Icons.edit_note, color: kGreyColor, enabled: UserSession.userModel.value.hasImplementationPermission),
                    const Divider(indent: 54),
                    _getDrawerNavItem(title: "Monitoring", icon: Icons.edit_note, color: kGreyColor, enabled: UserSession.userModel.value.hasMonitoringPermission),
                    const Divider(indent: 54),
                  ],
                  if(UserSession.userModel.value.isEnumerator)
                  _getDrawerNavItem(title: "Settings", icon: Icons.settings, color: kGreyColor),
                const Spacer(),
                const Divider(thickness: 1,),
                _getDrawerNavItem(title: "Logout", icon: Icons.logout_outlined, color: kRequiredRedColor),
              ],),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getDrawerNavItem(
      {required String title, required IconData icon, Color color = kPrimaryColor, bool enabled = true}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: enabled ? ()=> controller.onTap(title) : null,
        child: Row(
          children: [
            Icon(enabled ? icon : Icons.lock, size: 27, color: color),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: enabled ? kBlackColor : kGreyColor,
                  fontSize: 16,
                ),
              ),
            ),
            Icon(CupertinoIcons.forward, color: color),
          ],
        ),
      ),
    );
  }

}
