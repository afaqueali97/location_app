import 'package:flutter/cupertino.dart';
import '../../../controllers/screens/school/asc_section_h_controller.dart';
import '../../widgets/general_text_field.dart';

class AscSectionH extends StatelessWidget {
  final AscSectionHController controller;
  const AscSectionH({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // teaching staff
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            "Total No. of working Teaching staff",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        GeneralTextField(
          tfManager: controller.govtMaleTeacher,
          onChange: (_) => controller.calculateTotalTeachers(),
        ),
        GeneralTextField(
          tfManager: controller.govtFemaleTeacher,
          onChange: (_) => controller.calculateTotalTeachers(),
        ),
        GeneralTextField(
          tfManager: controller.nonGovtMaleTeacher,
          onChange: (_) => controller.calculateTotalTeachers(),
        ),
        GeneralTextField(
          tfManager: controller.nonGovtFemaleTeacher,
          onChange: (_) => controller.calculateTotalTeachers(),
        ),
        GeneralTextField(
          tfManager: controller.totalTeachers,
          readOnly: true,
        ),

        // non-teaching staff
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text(
            "Total No. of Non‐teaching staff",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        GeneralTextField(
          tfManager: controller.nonTeachingMaleStaff,
          onChange: (_) => controller.calculateTotalNonTeachingStaff(),
        ),
        GeneralTextField(
          tfManager: controller.nonTeachingFemaleStaff,
          onChange: (_) => controller.calculateTotalNonTeachingStaff(),
        ),
        GeneralTextField(
          tfManager: controller.totalNonTeachingStaff,
          readOnly: true,
        ),
      ],
    );
  }
}
