import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../utils/date_time_manager.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class GeneralDatePickerField extends StatelessWidget {

  final DateTimeManager dateManager;
  final double paddingHorizontal;
  final bool readOnly;
  final VoidCallback? onDateChange;

  const GeneralDatePickerField({super.key,
    required this.dateManager,
    this.paddingHorizontal=4,
    this.readOnly = false,
    this.onDateChange,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingHorizontal, vertical: kFieldVerticalMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: readOnly ? null : _selectDate,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(kFieldRadius),
                border:  Border.all(color: kFieldBorderColor),
                color: readOnly ? kCardColor : null,
              ),
              margin: const EdgeInsets.only(top: 7),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Obx(() => Text(
                      dateManager.formattedDateTime.value.isEmpty
                          ? dateManager.fieldName + (dateManager.mandatory ? '*' : '')
                          : dateManager.formattedDateTime.value,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: readOnly
                            ? kGreyColor
                            : dateManager.formattedDateTime.isEmpty
                            ? kTextHintColor
                            : kTextColor,
                      ),
                    )),
                  ),
                  Image.asset(
                    'assets/icons/calendar.png',
                    color: kTextHintColor,
                    width: 24,
                    height: 24,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Obx(() => Visibility(
            visible: dateManager.errorMessage.value.isNotEmpty,
            child: Text(
              dateManager.errorMessage.value,
              style: const TextStyle(color: kRequiredRedColor, fontSize: 12),
            ),
          )),
        ],
      ),
    );
  }

  void _selectDate() async {
    var now = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    try {
      DateTime? initDate = dateManager.dateTime;
      if(initDate==null){
        if(now.toString().split(' ').first == dateManager.firstDate.toString().split(' ').first){
          initDate =  dateManager.firstDate;
        } else if(now.toString().split(' ').first == dateManager.lastDate.toString().split(' ').first){
          initDate =  dateManager.lastDate;
        } else if(now.isAfter(dateManager.lastDate)){
          initDate =  dateManager.lastDate;
        } else if(now.isBefore(dateManager.firstDate)){
          initDate =  dateManager.firstDate;
        } else {
         initDate = now;
        }

      }
      final date = await showDatePicker(
        context: Get.context!,
        initialDate: initDate,
        firstDate: dateManager.firstDate,
        lastDate: dateManager.lastDate,
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light(useMaterial3: true).copyWith(
              primaryColor: kPrimaryColor,
              buttonTheme: const ButtonThemeData(buttonColor: kPrimaryColor), colorScheme: const ColorScheme.light(primary: kPrimaryColor).copyWith(secondary: kPrimaryColor),
            ),
            child: child!,
          );
        },
      );
      if (date!=null) {
        dateManager.validateDate(date: date);
        if(onDateChange != null) {
          onDateChange!();
        }
      }
    } catch (_) {}
  }


}
