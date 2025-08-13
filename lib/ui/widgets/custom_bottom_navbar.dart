import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/bottom_navigation_controller.dart';
import 'package:rsu_mobile/utils/colors.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomBottomNavBar extends GetView<BottomNavigationController> {

  @override
  Widget build(BuildContext context) {
    return Obx(()=>BottomAppBar(
      height: 75,
      color: kCardColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem(0, icon: CupertinoIcons.home, activateIcon: CupertinoIcons.house_fill, label: 'Home'),
          _buildNavItem(1, icon: CupertinoIcons.doc_person, activateIcon: CupertinoIcons.doc_person_fill, label: 'Surveys'),
          const SizedBox(width: 50),
          _buildNavItem(3, icon: CupertinoIcons.bell, activateIcon: CupertinoIcons.bell_fill, label: 'Notification'),
          _buildNavItem(4, icon: CupertinoIcons.person, activateIcon: CupertinoIcons.person_fill, label: 'Profile'),
        ],
      ),
    ));
  }


  Widget _buildNavItem(int index, {required IconData icon, required IconData activateIcon, required String label}) {
    final isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.onItemSelected(index),
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 8),
            Icon(isSelected ? activateIcon : icon, color: isSelected ? kPrimaryColor : kGreyColor, size: 22),
            FittedBox(
              child: Text(
                label,
                style: TextStyle(color: isSelected ? kPrimaryColor : kGreyColor, fontSize: 11, fontWeight: isSelected ? FontWeight.bold : null),
              ),
            )
          ],
        ),
      ),
    );
  }

}
