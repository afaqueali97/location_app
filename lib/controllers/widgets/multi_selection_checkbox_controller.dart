/// Created By: Amjad Jamali Created on 13-Aug-2025

import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/utils/user_session.dart';

import '../../utils/text_filter.dart';

class MultiSelectionCheckboxController {
  RxString errorMessage=''.obs;
  String title;
  final RxList<ItemModel> items;
  final RxList<ItemModel> selectedItems;
  bool mandatory;
  int maxSelection;

  MultiSelectionCheckboxController({required this.items, required this.selectedItems,required this.title, this.mandatory=true, int? maxSelection}) : maxSelection = maxSelection??items.length;

  final TextFieldManager otherTFController = TextFieldManager(
    'Specify Other',
    filter: TextFilter.name,
  );

  bool validate(){
    if(mandatory && selectedItems.isEmpty){
      errorMessage.value = "$title is Required!";
      // } else if(mandatory && selectedItems.length < maxSelection){
      // errorMessage.value = "Minimum $minLength Attachment${minLength == 1?' is': 's are'} Required!";
    } else {
      if(isOtherSpecifySelected) {
        return otherTFController.validate();
      } else {
        UserSession.isDataChanged.value = true;
        errorMessage.value = "";
      }
    }
    return errorMessage.isEmpty;
  }

  String get allSelectedItemTitles {
    if (selectedItems.isEmpty) return "";
    return selectedItems.map((item) => item.title).join(",");
  }

  String get allSelectedItemIds {
    if (selectedItems.isEmpty) return "";
    return selectedItems.map((item) => item.id).join(",");
  }

  void selectItemsFromIds(String idsString) {
    // Clear current selection
    selectedItems.clear();

    // Split the string into individual IDs
    final ids = idsString.split(',').map((id) => id.trim()).where((id) => id.isNotEmpty);

    // Find matching items and add to selectedItems
    for (final id in ids) {
      final item = items.firstWhereOrNull((item) => item.id == id);
      if (item != null) {
        selectedItems.add(item);
      }
    }
  }

  void selectItemsFromTitles(String titlesString) {
    // Clear current selection
    selectedItems.clear();

    // Split the string into individual titles
    final titles = titlesString.split(',').map((title) => title.trim()).where((title) => title.isNotEmpty);

    // Find matching items and add to selectedItems
    for (final title in titles) {
      final item = items.firstWhereOrNull((item) => item.title == title);
      if (item != null) {
        selectedItems.add(item);
      }
    }
  }

  void clear(){
    selectedItems.clear();
  }

  ItemModel get selectedItem => selectedItems.isNotEmpty && maxSelection == 1 ? selectedItems.first : ItemModel.empty();

  bool get isOtherSpecifySelected => selectedItems.any((item) => item.title == "Other");
  bool get isYesSelected => selectedItems.any((item) => item.title.toLowerCase() == "yes");

  // String get getOtherSpecifiedText => otherTFController.text;

}
