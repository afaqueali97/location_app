import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/wash/wash_list_screen_controller.dart';
import 'package:rsu_mobile/controllers/widgets/custom_loading_widget.dart';
import 'package:rsu_mobile/models/wash_survey_model.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class WashListScreen extends GetView<WashListScreenController> {

  const WashListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "Wash List",
      scaffoldKey: controller.scaffoldKey,
      onRefresh: controller.fetchData,
      // appBarHeight: 150,
      body: _getBody(),
    );
  }

  Widget _getBody() {
    return Obx(()=> Column(children: [
      CustomLoadingWidget(controller.isDataLoading.value, controller.washSurveys.isEmpty),
      for (var value in controller.washSurveys)
        _statusCard(value),
    ]),
    );
  }

  Widget _statusCard(WashSurveyModel item) {
    return Container(
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        title: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                item.info.contactOfRespondent,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextColor),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                item.info.village,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextColor),
              ),
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          color: kWhiteColor,
          // icon: const Icon(Icons.more_horiz),
          onSelected: (action) {
            controller.onTapItem(item, action);
          },
          itemBuilder: (context) => [
            _buildPopupItem('View', Icons.visibility),
            _buildPopupItem('Edit', Icons.edit_note),
            _buildPopupItem('Delete', CupertinoIcons.delete),
          ],
        ),
      ),
    );
  }

  PopupMenuEntry<String> _buildPopupItem(String action, IconData icon){
    return PopupMenuItem(
      value: action.toLowerCase(),
      height: 32,
      textStyle: TextStyle(color: kGreyColor),
      child: Row(
        children: [
          Icon(icon, size: 18, color: kGreyColor,),
          SizedBox(width: 8),
          Text(action, style: TextStyle(color: kGreyColor),),
        ],
      ),
    );
  }


}
