import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/widgets/browse_image_controller.dart';
import 'package:rsu_mobile/models/data_enumerator_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/string_utils.dart';

import '../../../local_db/services/school/asc_section_i_floor_service.dart';
import '../../../local_db/services/school/image_floor_service.dart';
import '../../../models/asc_form/asc_section_i_model.dart';
import '../../../models/image_model.dart';
import '../../../models/item_model.dart';
import '../../../ui/widgets/dropdown_controller.dart';
import '../../../utils/date_time_manager.dart';
import '../../../utils/dummy_data.dart';
import '../../../utils/log.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/multi_selection_checkbox_controller.dart';
import '../../widgets/text_field_manager.dart';

class AscSectionIController {

  // TFM
  final TextFieldManager nameTFM = TextFieldManager('Name', filter: TextFilter.name);
  final TextFieldManager cnicTFM = TextFieldManager('CNIC', filter: TextFilter.cnic);
  final TextFieldManager phoneTFM = TextFieldManager('Contact No. (Tele/Mob)', filter: TextFilter.mobile);
  final TextFieldManager emailTFM = TextFieldManager(' Email Address', filter: TextFilter.email, mandatory: false);
  final TextFieldManager dataEnumNameTFM = TextFieldManager('Name', filter: TextFilter.name);
  final TextFieldManager dataEnumCNICTFM = TextFieldManager(' CNIC No', filter: TextFilter.cnic);
  final TextFieldManager dataEnumPhoneTFM = TextFieldManager('Contact No', filter: TextFilter.mobile);
  final TextFieldManager remarksTFM = TextFieldManager('Remarks', mandatory: false);

  // MSC
  final MultiSelectionCheckboxController genderMSC = MultiSelectionCheckboxController(title: 'Gender', items: RxList(DummyData.getGenders), selectedItems: RxList(), maxSelection: 1, mandatory: false);
  final MultiSelectionCheckboxController designationMSC = MultiSelectionCheckboxController(title: 'Designation', items: RxList(DummyData.getDesignations), selectedItems: RxList(), maxSelection: 1, mandatory: false);
  final MultiSelectionCheckboxController addDataEnumeratorMSC = MultiSelectionCheckboxController(title: 'Data Collector / Enumerator', items: RxList(DummyData.getAddDataEnumerator), selectedItems: RxList(), maxSelection: 1, mandatory: false);

  // DDC
  final DropdownController dataEnumeratorDDC = DropdownController(title: 'Data Enumerator', items: RxList(DummyData.getDataEnumerators), mandatory: false);

  final DateTimeManager dateDTM = DateTimeManager("Date",mandatory: false,firstDate: DateTime(1900),lastDate: DateTime.now());
  final BrowseImageController ascImagesIMC = BrowseImageController(title: 'ASC Images', hint: 'Please attach at least 4 images');

  AscSectionIModel ascSectionIModel = AscSectionIModel();
  Rx<DataEnumeratorModel> dataEnumerator = DataEnumeratorModel().obs;

  void onDataEnumeratorSelected(dynamic selectedItem) {
    if (selectedItem != null) {
      ProgressDialog().showDialog();
      Future.delayed(const Duration(milliseconds: 300), () {
        dataEnumerator.value = DummyData().getDataEnumeratorById(id: selectedItem.id);
        dataEnumNameTFM.controller.text = dataEnumerator.value.name;
        dataEnumCNICTFM.controller.text = dataEnumerator.value.cnic;
        dataEnumPhoneTFM.controller.text = dataEnumerator.value.phone;
        ProgressDialog().dismissDialog();
      });
    } else {
      dataEnumerator.value = DataEnumeratorModel();
      dataEnumNameTFM.controller.clear();
      dataEnumCNICTFM.controller.clear();
      dataEnumPhoneTFM.controller.clear();
    }
  }

  void populateSectionIData(AscSectionIModel ascSectionI) async {
    ascSectionIModel = ascSectionI;
    nameTFM.controller.text = ascSectionI.name;
    cnicTFM.controller.text = ascSectionI.cnic;
    phoneTFM.controller.text = ascSectionI.phone;
    emailTFM.controller.text = ascSectionI.email;
    remarksTFM.controller.text = ascSectionI.remarks;
    ascImagesIMC.urls.value = ascSectionI.ascImage;
    genderMSC.selectItemsFromTitles(ascSectionI.gender);
    designationMSC.selectItemsFromTitles(ascSectionI.designation);
    designationMSC.otherTFController.controller.text = ascSectionI.designationOtherSpecify;
    dateDTM.formattedDateTime.value = ascSectionI.date.formatDate;
    dateDTM.dateTime = ascSectionI.date.parseToDateTime;
    addDataEnumeratorMSC.selectItemsFromTitles(ascSectionI.isAddEnumerator);
    if(addDataEnumeratorMSC.selectedItem.id =="0"){
      dataEnumNameTFM.controller.text = ascSectionI.dataEnumName;
      dataEnumCNICTFM.controller.text = ascSectionI.dataEnumCnic;
      dataEnumPhoneTFM.controller.text = ascSectionI.dataEnumPhone;
    }else{
      DataEnumeratorModel dataEnumeratorModel = DummyData().getDataEnumeratorById(id: ascSectionI.dataEnumerator);
      if( dataEnumeratorModel.id.isNotEmpty) {
        dataEnumeratorDDC.selectedItem.value = ItemModel(dataEnumeratorModel.id,dataEnumeratorModel.name);
        onDataEnumeratorSelected(dataEnumeratorModel);
      } else {
        dataEnumeratorDDC.selectedItem.value = null;
        onDataEnumeratorSelected(null);
      }
    }

    Log.debug("ASC Section I Data Populated: ${ascSectionI.toString()}", tag: 'ASC_SECTION_I');
  }

  Future<AscSectionIModel> onSubmitPressed({required int ascId}) async {
    removeFocus();
    if (validateAscSectionI()) {
      ascSectionIModel
        ..ascId = ascId
        ..name = nameTFM.controller.text
        ..cnic = cnicTFM.controller.text
        ..phone = phoneTFM.controller.text
        ..email = emailTFM.controller.text
        ..gender = genderMSC.allSelectedItemTitles
        ..designation = designationMSC.allSelectedItemTitles
        ..designationOtherSpecify = designationMSC.otherTFController.controller.text
        ..date = dateDTM.formattedDateTime.toString().split(" ").first
        ..dataEnumerator = dataEnumeratorDDC.selectedItem.value?.id  ?? ''
        ..isAddEnumerator = addDataEnumeratorMSC.allSelectedItemTitles
        ..dataEnumName = dataEnumNameTFM.controller.text
        ..dataEnumCnic = dataEnumCNICTFM.controller.text
        ..dataEnumPhone = dataEnumPhoneTFM.controller.text
        ..remarks = remarksTFM.controller.text
        ..ascImage = ascImagesIMC.urls;
      ascSectionIModel.id = await saveToLocalDB(ascSectionIModel);
      return ascSectionIModel;
    }
    return AscSectionIModel();
  }

  bool validateAscSectionI() {
    bool isValid = true;
      isValid &= nameTFM.validate();
      isValid &= cnicTFM.validate();
      isValid &= phoneTFM.validate();
      isValid &= emailTFM.validate();
      isValid &= genderMSC.validate();
      isValid &= designationMSC.validate();
      isValid &= dateDTM.validateDate();
      // isValid &= dataEnumeratorDDC.validate();
      // isValid &= dataEnumNameTFM.validate();
      // isValid &= dataEnumCNICTFM.validate();
      // isValid &= dataEnumPhoneTFM.validate();
      isValid &= remarksTFM.validate();
      isValid &= ascImagesIMC.validate();
      if(dataEnumeratorDDC.selectedItem.value?.id == "0") {
        isValid &= dataEnumNameTFM.validate();
        isValid &= dataEnumCNICTFM.validate();
        isValid &= dataEnumPhoneTFM.validate();
      }
    return isValid;
  }

  Future<int> saveToLocalDB(AscSectionIModel ascSectionI) async {
    int ascSectionIId = await AscSectionIFloorService().saveOrUpdateAscSectionI(ascSectionI: ascSectionI);
    return ascSectionIId;
  }

  void removeFocus() {
    nameTFM.removeFocus;
    cnicTFM.removeFocus;
    phoneTFM.removeFocus;
    emailTFM.removeFocus;
    dataEnumNameTFM.removeFocus;
    dataEnumCNICTFM.removeFocus;
    dataEnumPhoneTFM.removeFocus;
    remarksTFM.removeFocus;
    designationMSC.otherTFController.removeFocus;
  }

}