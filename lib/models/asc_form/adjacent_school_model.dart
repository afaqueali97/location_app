import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/ui/widgets/dropdown_controller.dart';

import '../../utils/dummy_data.dart';
import '../../utils/text_filter.dart';
// Created By Bilawal Mehmood on 17 August 2025
class AdjacentSchoolModel {
  String id = '';
  String semisCode = '';
  String schoolName = '';
  String type = '';
  String distance = '';

  // Controllers
  final TextFieldManager semisCodeTFM;
  final TextFieldManager schoolNameTFM;
  final TextFieldManager distanceTFM;
  final DropdownController typeDDC;

  AdjacentSchoolModel({
    required this.id,
    required this.semisCode,
    required this.schoolName,
    required this.type,
    required this.distance,
  }) : semisCodeTFM = TextFieldManager('SEMIS Code',filter: TextFilter.number, mandatory: false, length: 9),
    schoolNameTFM = TextFieldManager('School Name ',filter: TextFilter.name, mandatory: false),
    distanceTFM = TextFieldManager('Distance (in KM)', filter: TextFilter.number, mandatory: false, length: 5),
    typeDDC = DropdownController(title: 'Type of School',items: RxList(DummyData.getAdjacentSchoolType),mandatory: false);

  factory AdjacentSchoolModel.fromJson(Map<String, dynamic> json) {
    return AdjacentSchoolModel(
      id: json['id'],
      semisCode: json['semisCode'],
      schoolName: json['schoolName'],
      type: json['type'],
      distance: json['distance'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'semisCode': semisCode,
      'schoolName': schoolName,
      'type': type,
      'distance': distance,
    };
  }

  @override
  String toString() {
    return 'AdjacentSchoolModel{id: $id, semisCode: $semisCode, schoolName: $schoolName, type: $type, distance: $distance}';
  }
}