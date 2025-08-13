import 'package:get/get.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class NotificationModel {
  String id = "";
  String title = "";
  String subTitle = "";
  RxBool isRead = false.obs;
  String createdAt = '';

  NotificationModel({
    this.id = '',
    required this.title,
    this.subTitle = "Lorem ipsum dolor sit amet, consectetur adipiscing elitdolor sit amet, consectetur adipiscing elit.",
    required this.createdAt,
  });

  NotificationModel.empty();


  NotificationModel.fromJson(Map<String, dynamic> json){
    id = "${json['id'] ?? ''}";
    title = json['title'] ?? '';
    subTitle = json['subTitle'] ?? '';
    createdAt = json['time'] ?? '';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
    };
  }



  @override
  String toString() {
    return '$id, $title, $subTitle, $createdAt';
  }
}