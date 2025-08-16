import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/colors.dart';

class CustomTable extends StatelessWidget {
  final String tableName;
  final String title;
  final double cellWidth;
  final double titleWidth;
  final bool forRepeater;
  final RxString _selectedRow = RxString('');
  final Map<String, String> headings;
  final Map<String, dynamic> data;
  final void Function()? onDataChanged;

  CustomTable({super.key, required this.data, required this.headings, this.onDataChanged, this.cellWidth=55, this.titleWidth=55, this.tableName='', this.title='', this.forRepeater = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(bottom: 20),
          child: Obx(() =>
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: kBlackColor, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  children: [
                    Visibility(visible: _selectedRow.value.isEmpty, child: Container()),
                    _buildHeading(),
                    for(var e in data.entries)
                      _buildRow(e.key, e.value),
                  ],
                ),
              ),
          ),
        ),
      ],
    );
  }




  IntrinsicHeight _buildHeading() {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(tableName, '', width: titleWidth),
            for(var e in headings.entries)
              _buildTitle(e.key, e.value, width: cellWidth),
          ]),
    );
  }



  Widget _buildTitle(String title, String fieldName, {double width = 55}){
    return Container(
      width: width,
      alignment: Alignment.center,
      color: kFieldBorderColor,
      margin: EdgeInsets.all(1),
      padding: EdgeInsets.all(2),
      child: Text(title, style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );

  }


  IntrinsicHeight _buildRow(String title, dynamic grades) {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(title, '', width: titleWidth),
            for(var e in headings.entries)
              _buildCell(e.value, grades),
          ]),
    );
  }

  Widget _buildCell(String fieldName, dynamic grades){
    return GestureDetector(
      onTap: fieldName == 'total' ? null : ()=> _onTapEditCell(fieldName, grades),
      child: Container(
        width: cellWidth,
        color: kLightGreyColor,
        margin: EdgeInsets.all(1),
        padding: EdgeInsets.all(2),
        alignment: Alignment.center,
        child: Text(grades.getValue(fieldName)),
      ),
    );

  }


  void _onTapEditCell(String fieldName, dynamic grades) {
    _selectedRow.value = fieldName;
    CustomDialogs().confirmationDialog(value:grades.getValue(fieldName), yesFunction: (value){
      grades.setValue(fieldName, value);
      _selectedRow.refresh();
      if(onDataChanged!=null) onDataChanged!();
    });
  }


}
