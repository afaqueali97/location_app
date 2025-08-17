import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';
import '../../../controllers/screens/school/asc_section_f_controller.dart';
import '../../widgets/general_text_field.dart';

class AscSectionF extends StatelessWidget {
  final AscSectionFController controller;
  const AscSectionF({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GeneralTextField(tfManager: controller.costCenterTFM),
          CustomSectionHeader(title: 'School Management Committee (SMC)'),
          MultiSelectionCheckbox(controller: controller.isSMCReceivedMSC),
          if(controller.isSMCReceivedMSC.isYesSelected)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GeneralTextField(tfManager: controller.totalSMCFundPriceTFM),
              CustomSectionHeader(title: 'Head‐wise detail of amount utilized Rs'),
              GeneralTextField(
                tfManager: controller.infrastructurePriceTFM,
                onChange: (_) => controller.calculateTotalUtilized(),
              ),
              GeneralTextField(
                tfManager: controller.learningMTPriceTFM,
                onChange: (_) => controller.calculateTotalUtilized(),
              ),
              GeneralTextField(
                tfManager: controller.cleanEnvironmentTFM,
                onChange: (_) => controller.calculateTotalUtilized(),
              ),
              GeneralTextField(
                tfManager: controller.totalUtilizedTFM,
                readOnly: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
