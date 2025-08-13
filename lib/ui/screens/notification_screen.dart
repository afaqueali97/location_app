import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rsu_mobile/controllers/screens/notification_screen_controller.dart';
import 'package:rsu_mobile/controllers/widgets/custom_loading_widget.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import '../../models/notification_model.dart';
import '../../utils/colors.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class NotificationScreen extends GetView<NotificationScreenController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "Notifications",
      scaffoldKey: controller.scaffoldKey,
      onRefresh: controller.fetchNotifications,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 20, bottom: 20),
        child: Obx(()=> Column(
            children: [
              CustomLoadingWidget(controller.isDataLoading.value, controller.notifications.isEmpty),
              for (int i = 0; i < controller.notifications.length; i++)
                _notificationCard(controller.notifications[i]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _notificationCard(NotificationModel notification) {
    return GestureDetector(
      onTap: ()=> notification.isRead.value = true,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: kWhiteColor,
          boxShadow: [BoxShadow(color: kCardShadowColor, blurRadius: 1)]
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: CircleAvatar(
                backgroundColor: kCardColor,
                radius: 20,
                child: Icon(notification.isRead.isTrue ? Icons.notifications_none : Icons.notifications, size: 28),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(notification.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.roboto(color: kBlackColor,fontSize: 14,fontWeight: notification.isRead.isTrue ? FontWeight.normal : FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(notification.createdAt.formatReceivedTime,
                        style: GoogleFonts.roboto(
                        color: kTextHintColor,
                        fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(notification.subTitle,
                    style: GoogleFonts.roboto(color: kTextHintColor,fontSize: 12,fontWeight: notification.isRead.isTrue ? FontWeight.normal : FontWeight.bold),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}