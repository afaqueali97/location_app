import 'package:get/get.dart';
import 'package:rsu_mobile/enums/sync_key.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class SyncItemModel {
  SyncKeyName title = SyncKeyName.none;
  String icon = '';
  RxBool isCompleted = false.obs;
  RxBool isSyncing =  false.obs;
  RxBool isFailed = false.obs;
  RxBool iEnable = false.obs;
  RxDouble progress = 0.0.obs;
  RxInt length = 0.obs;

  SyncItemModel({required this.title, required this.icon, required this.isCompleted, required this.isSyncing, required this.progress, required this.length, required this.isFailed, required this.iEnable});

  SyncItemModel.empty();

}

