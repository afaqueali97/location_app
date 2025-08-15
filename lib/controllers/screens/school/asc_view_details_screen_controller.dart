import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/asc_model.dart';
import '../../../models/item_model.dart';
import '../../../utils/dummy_data.dart';

class AscViewDetailsScreenController extends GetxController{
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  ASCModel ascModel = Get.arguments;
  List<ItemModel> sections = DummyData.getASCSections;
  RxInt currentSection = 0.obs;


  void onTapStep(int sectionIndex) {
    currentSection.value = sectionIndex;
  }


}
