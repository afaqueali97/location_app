import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/notification_model.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class NotificationScreenController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  RxList<NotificationModel> notifications = RxList([]);

  RxBool isDataLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  @override
  void onReady() {
    // initializeNotifications();
    super.onReady();
  }

  Future<void> fetchNotifications() async {
    await Future.delayed(Duration(seconds: 2));


    DateTime now = DateTime.now();
    notifications.assignAll([
      NotificationModel(title: "Survey Uploaded", createdAt: now.toString()),
      NotificationModel(title: "Important Notification", createdAt: now.subtract(Duration(minutes: 34)).toString()),
      NotificationModel(title: "Survey Created", createdAt: now.subtract(Duration(hours: 1)).toString()),
      NotificationModel(title: "Notification 2", createdAt: now.subtract(Duration(hours: 2)).toString()),
      NotificationModel(title: "Notification New", createdAt: now.subtract(Duration(hours: 6)).toString()),
      NotificationModel(title: "Survey Created", createdAt: now.subtract(Duration(days: 1)).toString()),
      NotificationModel(title: "Important Notification", createdAt: now.subtract(Duration(days: 2)).toString()),
      NotificationModel(title: "Survey Created", createdAt: now.subtract(Duration(days: 3)).toString())..isRead.value = true,
      NotificationModel(title: "Notification", createdAt: now.subtract(Duration(days: 10)).toString())..isRead.value = true,
      NotificationModel(title: "Survey Created", createdAt: now.subtract(Duration(days: 15)).toString()),
      NotificationModel(title: "Survey Created", createdAt: '09-06-2025 13:24:15'),
      NotificationModel(title: "Survey Uploaded", createdAt: '28-04-2025 13:24:15'),
      NotificationModel(title: "Survey Uploaded", createdAt: '24-03-2025 13:24:15'),
      NotificationModel(title: "Survey Created", createdAt: '11-06-2024 13:24:15'),
      NotificationModel(title: "Survey Created", createdAt: '15-02-2024 13:24:15'),
    ]);

    isDataLoading.value = false;
  }

}
