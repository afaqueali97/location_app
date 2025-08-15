
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/local_db/services/school/asc_floor_service.dart';
import 'package:rsu_mobile/models/asc_model.dart';
import 'package:rsu_mobile/utils/constants.dart';

import '../../../ui/widgets/custom_dialogs.dart';
import '../../../utils/log.dart';

/// Created By: Bilawal Mehmood Created on 14-Aug-2025
class ASCFormListScreenController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RxList<ASCModel> ascForms = RxList();
  RxBool isDataLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    var ascResponse = await ASCFloorService().fetchAllASCList();
    if (ascResponse is List<ASCModel>) {
      ascForms.value = ascResponse;
      Log.debug('ASC List Fetched: ${ascForms[0].generalInfo.semisCode}', tag: 'ASC_DATA');
    }
    isDataLoading.value = false;
  }


  Future<void> onTapItem(ASCModel item, String action) async {
    if (action == 'view') {
      Log.debug(item.toString(), tag: 'ASC_DATA');
      // Get.toNamed(kSurveyViewDetailScreenRoute,arguments: item);
    } else if (action == 'edit') {
      Get.toNamed(kASCMainScreenRoute, arguments: [item.id, item.currentSectionId]);
    } else if (action == 'delete') {
      CustomDialogs().showAwesomeConfirmationDialog('Are you sure you want to delete this record ?', onOkBtnPressed: () {
        ASCFloorService().deleteASCById(item.id ?? -1);
        fetchData();
      });
    }
  }
}



