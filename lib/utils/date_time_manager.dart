import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rsu_mobile/utils/string_utils.dart';
import 'package:rsu_mobile/utils/user_session.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class DateTimeManager {

  DateTime? dateTime;
  DateTime firstDate;
  DateTime lastDate;
  String fieldName;
  bool mandatory;
  RxString formattedDateTime = "".obs;
  RxString errorMessage=''.obs;
  String pattern;

  DateTimeManager(this.fieldName, {this.pattern='dd-MM-yyyy', DateTime? firstDate, DateTime? lastDate, this.mandatory = true}) :
        firstDate=firstDate??DateTime.now(),
        lastDate=lastDate??DateTime(DateTime.now().year+10, DateTime.now().month, DateTime.now().day);

  bool validateDate({DateTime? date}){
    if(date!=null) {
      dateTime = date;
    }
    if (dateTime != null && !(dateTime.isBlank!)) {
      formattedDateTime.value = DateFormat(pattern).format(dateTime!);
      errorMessage.value = "";
      UserSession.isDataChanged.value = true;
    } else {
      dateTime = null;
      formattedDateTime.value = "";
      errorMessage.value = mandatory ? "$fieldName is required!":"";
    }
    return errorMessage.isEmpty;
  }


  String getFormattedDateTime({String? pattern}){
    if(dateTime!=null && !dateTime.isBlank!) {
      return DateFormat(pattern??this.pattern).format(dateTime!);
    } else {
      return formattedDateTime.value;
    }
  }


  void clear(){
    dateTime=null;
    formattedDateTime.value = "";
    errorMessage.value='';
  }

  void parse(String dateStr){
    dateTime  = dateStr.parseToDateTime;
    if(dateTime != null){
      if(!dateTime!.isBefore(firstDate) && !dateTime!.isAfter(lastDate)){
        validateDate();
      } else {
        dateTime = null;
        formattedDateTime.value = '';
      }
    }
  }
}