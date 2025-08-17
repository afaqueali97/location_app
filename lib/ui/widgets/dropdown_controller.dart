import 'package:get/get.dart';
import 'package:rsu_mobile/utils/log.dart';
import 'package:rsu_mobile/utils/user_session.dart';

import '../../controllers/widgets/text_field_manager.dart';
import '../../utils/text_filter.dart';
import '../../models/item_model.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class DropdownController {

  final RxString errorMessage=''.obs;
  final Rx<dynamic> selectedItem=Rx(null);
  String title;
  String hintText;
  final RxList<dynamic> items;

  bool mandatory;

  DropdownController({required this.title, required this.items, this.mandatory=true,  this.hintText='',});

  final TextFieldManager otherTFController = TextFieldManager(
    'Specify Other',
    filter: TextFilter.name,
  );

  bool validate(){
    if(selectedItem.value == null){
      errorMessage.value = mandatory ?"Please select $title" : '';
    } else {
      if(isOtherSpecifySelected) {
        return otherTFController.validate();
      } else {
        UserSession.isDataChanged.value = true;
        errorMessage.value = "";
      }
    }
    Log.debug('$errorMessage',tag:  'validate 1');
    return errorMessage.isEmpty;
  }

  void setFirstItem(){
    if(items.isNotEmpty) {
        selectedItem.value = items.first;
    }
  }

  void clear(){
    items.clear();
    selectedItem.value = null;
  }

  void selectItemByTitle(String title) {
    selectedItem.value = items.firstWhereOrNull((item) => item is ItemModel && item.title == title);
  }

  bool get isOtherSpecifySelected => selectedItem.value.toString() == 'Other';

  // bool get isTitleUrdu => RegExp(r'[\u0600-\u06FF]').hasMatch(title);
}
