
import 'package:rsu_mobile/models/base_model.dart';
import 'package:rsu_mobile/models/item_model.dart';

class SurveyStatsModel extends BaseModel{

  String today = '0';
  String weekly = '0';
  String monthly = '0';

  List<ItemModel> monthlyWiseData = [];
  SurveyStatsModel.error(String message) {responseMessage = message;}

  SurveyStatsModel.fromJson(Map<String, dynamic> json) {
    today = json['today'] ?? '0';
    weekly = json['weekly'] ?? '0';
    monthly = json['monthly'] ?? '0';
  }



}
