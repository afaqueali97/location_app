
import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/enums/sync_key.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/models/sync_item_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/utils/common_code.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/user_session.dart';
import 'package:rsu_mobile/web_services/general_service.dart';

import '../../local_db/services/metadata/metadata_floor_service.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class SyncMetaDataScreenController extends GetxController {
  GlobalKey<ScaffoldState> syncMetaDataScaffoldKey = GlobalKey<ScaffoldState>();
  List<RxBool> isLocationEnable = [true.obs, false.obs, false.obs, false.obs, false.obs];
  RxBool isFirstTimeSyncing = RxBool(true);
  RxBool isFirstAfterLoggIn = RxBool(true);
  RxBool deleteMetaData = RxBool(false);
  RxBool isButtonEnable = RxBool(false);

  List<SyncItemModel> syncLocationItems = [
        SyncItemModel.empty()..title = SyncKeyName.district ..icon = 'assets/icons/location_icon.png',
        SyncItemModel.empty()..title = SyncKeyName.tehsil ..icon = 'assets/icons/location_icon.png',
        SyncItemModel.empty()..title = SyncKeyName.localCouncil ..icon = 'assets/icons/location_icon.png',
        SyncItemModel.empty()..title = SyncKeyName.deh ..icon = 'assets/icons/location_icon.png',
        SyncItemModel.empty()..title = SyncKeyName.village ..icon = 'assets/icons/location_icon.png',
      ];

  @override
  Future<void> onReady() async {
    isFirstTimeSyncing.value = (await UserSession().checkFirstTimeSyncStatus()) ;
    for (SyncItemModel item in syncLocationItems) {
      item.isCompleted.value = await UserSession().getDataSyncStatus(key: item.title.name);
      if(item.isCompleted.value && syncLocationItems.indexOf(item) != (syncLocationItems.length-1)){
        isLocationEnable[syncLocationItems.indexOf(item)+1].value = item.isCompleted.value;
      }
    }
    super.onReady();
  }

  Future<void> syncLocationData(SyncItemModel syncItem) async {
    if (isSyncingData()) return;
    syncItem.isSyncing.value = true;
    // if (await CommonCode().checkInternetAccess()) {
      try {
        bool success = false;
        switch (syncItem.title) {
          case SyncKeyName.district:
            success = await syncDistricts(syncItem);
            isLocationEnable[1].value = success;
            break;
          case SyncKeyName.tehsil:
            success = await syncTalukas(syncItem);
            isLocationEnable[2].value = success;
            break;
          case SyncKeyName.localCouncil:
            success = await syncUnionCouncils(syncItem);
            isLocationEnable[3].value = success;
            break;
          case SyncKeyName.deh:
            success = await syncDeh(syncItem);
            isLocationEnable[4].value = success;
            break;
          case SyncKeyName.village:
            success = await syncVillages(syncItem);
            break;
          default:
            success = false;
        }
        syncItem.isCompleted.value = success;
        await UserSession().saveDataSyncStatus(key: syncItem.title.name, value: syncItem.isCompleted.value);
      } catch (e) {
        syncItem.isSyncing.value = false;
        CommonCode().showToast(message: e.toString());
      }
    // } else {
    //   CustomDialogs().showDialog("No Internet", kNoInternetMsg, DialogType.warning);
    // }
    syncItem.isSyncing.value = false;
    isAllDataSynced();
  }

  Future<bool> syncDistricts(SyncItemModel item) async {
   try{
     await MetadataFloorService().deleteAllDistricts();
     List<ItemModel> districtList = await GeneralService().getDistrictList();
     if (districtList.isEmpty && DummyData.debugMode) {
      districtList = DummyData.getDistrictsData;
     }
     if (districtList.isNotEmpty) {
       item.length.value = districtList.length;
       for (int i = 0; i < districtList.length; i++) {
         item.progress.value = i.toDouble() + 1;
         await MetadataFloorService().saveDistrictToFloor(district: districtList[i]);
       }
       return true;
     } else {
       CustomDialogs().showErrorDialog("No Data", "No Data Found", DialogType.warning, kYellowColor);
       return false;
     }
   }
    catch(e){
      CommonCode().showToast(message: e.toString());
      return false;
    }
  }

  Future<bool> syncTalukas(SyncItemModel item) async {
   try{
     await MetadataFloorService().deleteAllTalukas();
     List<ItemModel> talukaList = await GeneralService().getTalukaList();
     if (talukaList.isEmpty && DummyData.debugMode) {
      talukaList = DummyData.getTalukasData;
     }
     if (talukaList.isNotEmpty) {
       item.length.value = talukaList.length;
       for (int i = 0; i < talukaList.length; i++) {
         item.progress.value = i.toDouble() + 1;
         await MetadataFloorService().saveTalukaToFloor(taluka: talukaList[i]);
       }
       return true;
     } else {
       CustomDialogs().showErrorDialog("No Data", "No Data Found", DialogType.warning, kYellowColor);
       return false;
     }
   }
    catch(e){
      CommonCode().showToast(message: e.toString());
      return false;
    }
  }

  Future<bool> syncUnionCouncils(SyncItemModel item) async {
    try{
      await MetadataFloorService().deleteAllUCts();
      List<ItemModel> unionCouncilList = await GeneralService().getUCList();
      if (unionCouncilList.isEmpty && DummyData.debugMode) {
      unionCouncilList = DummyData.getUCData;
     }
      if (unionCouncilList.isNotEmpty) {
        item.length.value = unionCouncilList.length;
        for (int i = 0; i < unionCouncilList.length; i++) {
          item.progress.value = i.toDouble() + 1;
          await MetadataFloorService().saveUCToFloor(uc: unionCouncilList[i]);
        }
        return true;
      } else {
        CustomDialogs().showErrorDialog("No Data", "No Data Found", DialogType.warning, kYellowColor);
        return false;
      }
    }
    catch(e){
      CommonCode().showToast(message: e.toString());
      return false;
    }
  }

  Future<bool> syncDeh(SyncItemModel item) async {
   try{
     await MetadataFloorService().deleteAllDehs();
     List<ItemModel> dehList = await GeneralService().getDehList();
     if (dehList.isEmpty && DummyData.debugMode) {
      dehList = DummyData.getDehData;
     }
     if (dehList.isNotEmpty) {
       item.length.value = dehList.length;
       for (int i = 0; i < dehList.length; i++) {
         item.progress.value = i.toDouble() + 1;
         await MetadataFloorService().saveDehToFloor(deh: dehList[i]);
       }
       return true;
     } else {
       CustomDialogs().showErrorDialog("No Data", "No Data Found", DialogType.warning, kYellowColor);
       return false;
     }
   }
    catch(e){
      CommonCode().showToast(message: e.toString());
      return false;
    }
  }

  Future<bool> syncVillages(SyncItemModel item) async {
   try{
     await MetadataFloorService().deleteAllVillages();
     List<ItemModel> villageList = await GeneralService().getVillageList();
     if (villageList.isEmpty && DummyData.debugMode) {
       villageList = DummyData.getVillageData;
     }
     if (villageList.isNotEmpty) {
       item.length.value = villageList.length;
       for (int i = 0; i < villageList.length; i++) {
         item.progress.value = i.toDouble() + 1;
         await MetadataFloorService().saveVillageToFloor(village: villageList[i]);
       }
       return true;
     } else {
       CustomDialogs().showErrorDialog("No Data", "No Data Found", DialogType.warning, kYellowColor);
       return false;
     }
   }
    catch(e){
      CommonCode().showToast(message: e.toString());
      return false;
    }
  }

  Future<bool> isSyncingCompleted() async {
     bool isAllDataSynced =
          !syncLocationItems.any((element) => element.isCompleted.isFalse);
      return isAllDataSynced;
  }

  bool isSyncingData() {
    if (syncLocationItems.any((element) => element.isSyncing.isTrue)) {
      CommonCode().showToast(message: 'Please wait\nSyncing is in process...');
      return true;
    } else {
      return false;
    }
  }

  Future<void> navigateToHomeScreen() async {
    if(!isButtonEnable.value) return;
     bool checkFirstTimeSync = await UserSession().checkFirstTimeSyncStatus();
      if (checkFirstTimeSync) {
        await UserSession().setFirstTimeSyncStatus(value: false);
      } else {
        isFirstTimeSyncing.value = checkFirstTimeSync;
      }

    await UserSession().saveDataSyncStatus(key: UserSession.keyAllDataSynced, value: true);
    Get.offAllNamed(kDashboardScreenRoute);
  }

  Future<void> isAllDataSynced() async {
    if ((await isSyncingCompleted())) {
      isFirstTimeSyncing.value = await UserSession().setFirstTimeSyncStatus(value: false);
      await UserSession().saveDataSyncStatus(key: UserSession.keyAllDataSynced, value: true);
      isButtonEnable.value = true;
    }
  }

  Future<bool> onBackPressed() async {
    if (!isSyncingData()) {
      if ((isFirstTimeSyncing.isTrue) && (await isSyncingCompleted())) {
        CustomDialogs().showAwesomeConfirmationDialog("Are you sure you want to skip the syncing process?\nAll Data will be lost.",
            onOkBtnPressed: () {
          exit(0);
        });
      } else {
        if (!(await isSyncingCompleted())) {
          CommonCode().showToast(message: 'Syncing Completed\nPlease continue to Home Screen');
        } else {
          return Future.value(true);
        }
      }
    }
    return Future.value(false);
  }
}
