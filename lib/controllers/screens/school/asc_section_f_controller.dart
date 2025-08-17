import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:rsu_mobile/controllers/widgets/multi_selection_checkbox_controller.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/log.dart';
import '../../../local_db/services/school/asc_section_f_floor_service.dart';
import '../../../models/asc_form/asc_section_f_model.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/text_field_manager.dart' show TextFieldManager;

class AscSectionFController {

  // TFM
  final TextFieldManager costCenterTFM = TextFieldManager('Cost Center / DDO code of this school', filter: TextFilter.number, length: 6);
  final TextFieldManager totalSMCFundPriceTFM = TextFieldManager('Total SMC funds utilized Rs', filter: TextFilter.number, length: 6);
  final TextFieldManager infrastructurePriceTFM = TextFieldManager('Infrastructure Maintenance Rs', filter: TextFilter.number, length: 6);
  final TextFieldManager learningMTPriceTFM = TextFieldManager('Learning Teaching Material Rs', filter: TextFilter.number, length: 6);
  final TextFieldManager cleanEnvironmentTFM = TextFieldManager('Clean & Healthy Environment', filter: TextFilter.number, length: 6);
  final TextFieldManager totalUtilizedTFM = TextFieldManager('Total Utilized', filter: TextFilter.number, length: 6);

  final MultiSelectionCheckboxController isSMCReceivedMSC = MultiSelectionCheckboxController(
    title: 'Is SMC received for the current year?',
    items: RxList(DummyData.getYesNoChoices),
    selectedItems: RxList(),
    maxSelection: 1,
    mandatory: false,
  );



  AscSectionFModel  ascSectionFModel = AscSectionFModel();


  void calculateTotalUtilized() {
    int a = int.tryParse(infrastructurePriceTFM.controller.text) ?? 0;
    int b = int.tryParse(learningMTPriceTFM.controller.text) ?? 0;
    int c = int.tryParse(cleanEnvironmentTFM.controller.text) ?? 0;
    totalUtilizedTFM.controller.text = (a + b + c).toString();
  }


  Future<AscSectionFModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateSectionFSection()) {
      ascSectionFModel
        ..ascId = ascId
        ..costCenter = costCenterTFM.controller.text
        ..isSMCReceived = isSMCReceivedMSC.allSelectedItemTitles
        ..totalSMCFundPrice = totalSMCFundPriceTFM.controller.text
        ..infrastructurePrice = infrastructurePriceTFM.controller.text
        ..learningMTPrice = learningMTPriceTFM.controller.text
        ..cleanEnvironment = cleanEnvironmentTFM.controller.text
        ..totalUtilized = totalUtilizedTFM.controller.text;

      ascSectionFModel.id = await saveToLocalDB(ascSectionFModel);
      return ascSectionFModel;
    }
    return AscSectionFModel();
  }

  bool validateSectionFSection() {
    bool isValid = true;

    isValid &= costCenterTFM.validate();
    isValid &= isSMCReceivedMSC.validate();
    if(isSMCReceivedMSC.isYesSelected) {
      isValid &= totalSMCFundPriceTFM.validate();
      isValid &= infrastructurePriceTFM.validate();
      isValid &= learningMTPriceTFM.validate();
      isValid &= cleanEnvironmentTFM.validate();
    } else {
      totalSMCFundPriceTFM.controller.text = '';
      infrastructurePriceTFM.controller.text = '';
      learningMTPriceTFM.controller.text = '';
      cleanEnvironmentTFM.controller.text = '';
      totalUtilizedTFM.controller.text = '';
    }


    return isValid;
  }

  void populateSectionFData(AscSectionFModel sectionFModel) {
    ascSectionFModel = sectionFModel;
    Log.debug('populateSectionFData: ${sectionFModel.toJson()}', tag: 'ASC_SECTION_F_CONTROLLER');
    costCenterTFM.controller.text = sectionFModel.costCenter;
    isSMCReceivedMSC.selectItemsFromTitles(sectionFModel.isSMCReceived);
    if(isSMCReceivedMSC.isYesSelected) {
      totalSMCFundPriceTFM.controller.text = sectionFModel.totalSMCFundPrice;
      infrastructurePriceTFM.controller.text = sectionFModel.infrastructurePrice;
      learningMTPriceTFM.controller.text = sectionFModel.learningMTPrice;
      cleanEnvironmentTFM.controller.text = sectionFModel.cleanEnvironment;
      totalUtilizedTFM.controller.text = sectionFModel.totalUtilized;
    }
  }

  Future<int> saveToLocalDB(AscSectionFModel sectionFModel) async {
    return await AscSectionFFloorService().saveOrUpdateAscSectionF(ascSectionF: sectionFModel);
  }

  void removeFocus() {
    costCenterTFM.removeFocus;
    totalSMCFundPriceTFM.removeFocus;
    infrastructurePriceTFM.removeFocus;
    learningMTPriceTFM.removeFocus;
    cleanEnvironmentTFM.removeFocus;
    totalUtilizedTFM.removeFocus;
  }
}
