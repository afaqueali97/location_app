import 'package:get/get.dart';
import '../../models/item_model.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class CustomCheckboxController extends GetxController {
  RxList<ItemModel> selectedOptions = RxList();
  List<ItemModel> options=[];

  CustomCheckboxController({required this.options});

  void toggleOption(ItemModel option) {
    if (selectedOptions.contains(option)) {
      selectedOptions.remove(option);
    } else {
      selectedOptions.add(option);
    }
  }
}
