import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/utils/colors.dart';

class GradesTable extends StatelessWidget {
  final String tableName;
  final String title;
  final double cellWidth;
  final double titleWidth;
  final bool forRepeater;
  final RxString _selectedRow = RxString('');
  final Map<String, GradesModel> data;
  final void Function()? onDataChanged;

  GradesTable({super.key, required this.data, this.onDataChanged, this.cellWidth=55, this.titleWidth=55, this.tableName='', this.title='', this.forRepeater = false});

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
                  children: forRepeater ? [
                    Visibility(visible: _selectedRow.value.isEmpty, child: Container()),
                    _buildRepeaterHeading(),
                    for(var e in data.entries)
                      _buildRepeaterRow(e.key, e.value),
                  ] : [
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



  IntrinsicHeight _buildRepeaterHeading() {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(tableName, '', width: titleWidth),
            _buildTitle('Class-IV', 'classFour', width: cellWidth),
            _buildTitle('Class-V', 'classFive', width: cellWidth),
            _buildTitle('Class-VI', 'classSix', width: cellWidth),
            _buildTitle('Class-VII', 'classSeven', width: cellWidth),
            _buildTitle('Class-VIII', 'classEight', width: cellWidth),
            _buildTitle('Total', 'total', width: cellWidth),
          ]),
    );
  }

  IntrinsicHeight _buildHeading() {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(tableName, '', width: titleWidth),
            _buildTitle('ECE', 'ece', width: cellWidth),
            _buildTitle('Kachi', 'kachi', width: cellWidth),
            _buildTitle('I', 'classOne', width: cellWidth),
            _buildTitle('II', 'classTwo', width: cellWidth),
            _buildTitle('III', 'classThree', width: cellWidth),
            _buildTitle('IV', 'classFour', width: cellWidth),
            _buildTitle('V', 'classFive', width: cellWidth),
            _buildTitle('VI', 'classSix', width: cellWidth),
            _buildTitle('VII', 'classSeven', width: cellWidth),
            _buildTitle('VIII', 'classEight', width: cellWidth),
            _buildTitle('IX', 'classNineOthers', width: cellWidth),
            _buildTitle('X', 'classTenOthers', width: cellWidth),
            _buildTitle('XI', 'classElevenOthers', width: cellWidth),
            _buildTitle('XII', 'classTwelveOthers', width: cellWidth),
            _buildTitle('Total', 'total', width: cellWidth),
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


  IntrinsicHeight _buildRepeaterRow(String title, GradesModel grades) {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(title, '', width: titleWidth),
            _buildCell('classFour', grades),
            _buildCell('classFive', grades),
            _buildCell('classSix', grades),
            _buildCell('classSeven', grades),
            _buildCell('classEight', grades),
            _buildCell('total', grades),
          ]),
    );
  }

  IntrinsicHeight _buildRow(String title, GradesModel grades) {
    return IntrinsicHeight(
      child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitle(title, '', width: titleWidth),
            _buildCell('ece', grades),
            _buildCell('kachi', grades),
            _buildCell('classOne', grades),
            _buildCell('classTwo', grades),
            _buildCell('classThree', grades),
            _buildCell('classFour', grades),
            _buildCell('classFive', grades),
            _buildCell('classSix', grades),
            _buildCell('classSeven', grades),
            _buildCell('classEight', grades),
            _buildCell('classNineOthers', grades),
            _buildCell('classTenOthers', grades),
            _buildCell('classElevenOthers', grades),
            _buildCell('classTwelveOthers', grades),
            _buildCell('total', grades),
          ]),
    );
  }

  Widget _buildCell(String fieldName, GradesModel grades){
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


  void _onTapEditCell(String fieldName, GradesModel grades) {
    _selectedRow.value = fieldName;
    CustomDialogs().confirmationDialog(value:grades.getValue(fieldName), yesFunction: (value){
      grades.setValue(fieldName, value);
      _selectedRow.refresh();
      if(onDataChanged!=null) onDataChanged!();
    });
  }


}
