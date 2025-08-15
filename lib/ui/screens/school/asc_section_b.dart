import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';

import '../../../controllers/screens/school/asc_section_b_controller.dart';
import '../../widgets/custom_section_header.dart';
import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class AscSectionB extends StatelessWidget {

  final AscSectionBController controller;


  const AscSectionB({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          SizedBox(height: 12),
          CustomSectionHeader(title: 'School Building Detail'),
          GeneralTextField(tfManager: controller.schoolAreaTFM),
        ]);
  }



}