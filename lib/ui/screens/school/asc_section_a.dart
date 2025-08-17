import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_section_a_controller.dart';
import 'package:rsu_mobile/controllers/widgets/text_field_manager.dart';
import 'package:rsu_mobile/models/asc_form/adjacent_school_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_section_header.dart';
import 'package:rsu_mobile/ui/widgets/dropdown_controller.dart';
import 'package:rsu_mobile/ui/widgets/general_button.dart';
import 'package:rsu_mobile/ui/widgets/general_date_picker_field.dart';
import 'package:rsu_mobile/ui/widgets/multi_selection_checkbox.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';

import '../../../utils/colors.dart';
import '../../../utils/text_filter.dart';
import '../../widgets/general_dropdown.dart';
import '../../widgets/general_text_field.dart';

class ASCSectionA extends StatelessWidget {

  final ASCSectionAController controller;


  const ASCSectionA({super.key,required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
        ()=> Column(
          mainAxisSize: MainAxisSize.min,
        children: [
        SizedBox(height: 12),
        GeneralTextField(tfManager: controller.visitDateTFM,readOnly: true,),
        GeneralTextField(tfManager: controller.yearTFM, readOnly: true),
        // TFMs for General Information Section
        GeneralDropdown(controller: controller.semisCodeDDC, onItemChanged: controller.onSemisCodeChanged),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child:GeneralTextField(tfManager: controller.latitudeTFM)),
            SizedBox(width: 8),
            Flexible(child:  GeneralTextField(tfManager: controller.longitudeTFM)),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child:GeneralTextField(tfManager: controller.yearOfEstablishmentTFM)),
            SizedBox(width: 8),
            Flexible(child:  GeneralTextField(tfManager: controller.clusterCodeTFM)),
          ],
        ),
        Obx(()=> Visibility(visible:controller.isSchoolNameShow.value, child: GeneralTextField(tfManager: controller.schoolNamePrefixTFM,readOnly: true))),
        GeneralTextField(tfManager: controller.phoneTFM),
        GeneralTextField(tfManager: controller.presentAddressTFM, maxLines: 3),
        Obx(()=> Visibility(visible:controller.districtDDC.selectedItem.value!=null , child: GeneralDropdown(controller: controller.districtDDC, readOnly: true))),
        Obx(()=> Visibility(visible:controller.talukaDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.talukaDDC, readOnly: true))),
        Obx(()=> Visibility(visible:controller.ucDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.ucDDC, readOnly: true))),
        GeneralDropdown(controller: controller.dehDDC, onItemChanged: controller.onDehChanged),
        GeneralDropdown(controller: controller.villageDDC, onItemChanged: controller.onVillageChanged),
        GeneralDropdown(controller: controller.tappaDDC, onItemChanged: controller.onTappaChanged),
        Obx(()=> Visibility(visible:controller.regionDDC.selectedItem.value!=null , child:GeneralDropdown(controller: controller.regionDDC, readOnly: true))),
        GeneralTextField(tfManager: controller.nationalAssemblyTFM),
        GeneralTextField(tfManager: controller.provincialAssemblyTFM),
        MultiSelectionCheckbox(controller: controller.visibleLocationMSC),
        MultiSelectionCheckbox(controller: controller.locationMSC),
        MultiSelectionCheckbox(controller: controller.schoolLocatedMSC),
        Obx(()=> Visibility(visible:controller.levelMSC.selectedItems.isNotEmpty , child:MultiSelectionCheckbox(controller: controller.levelMSC))),
        MultiSelectionCheckbox(controller: controller.genderMSC),
        MultiSelectionCheckbox(controller: controller.shiftMSC),
        GeneralDropdown(controller: controller.schoolAdministrationDDC),
        CustomSectionHeader(title: 'School Status'),
        GeneralDropdown(controller: controller.schoolStatusDetailDDC),
        if(controller.schoolStatusDetailDDC.selectedItem.value?.title == "Closed")
          Column(
            children: [
              GeneralDropdown(controller: controller.schoolCLoseDurationDDC),
              GeneralDropdown(controller: controller.schoolReasonCloseDDC),
            ],
          ),
        CustomSectionHeader(title: 'Consolidation, Clustering, Surrounding Branch School and Adoption of School Information'),
        GeneralDropdown(controller: controller.isBranchSchoolDDC, onItemChanged: controller.onBranchSchoolChanged),
        if(controller.isBranchSchoolDDC.selectedItem.value?.title.toString().toLowerCase() == "yes")
          GeneralTextField(tfManager: controller.semisMainGateTFM),
        GeneralDropdown(controller: controller.isCampusSchoolDDC, onItemChanged: controller.onCampusSchoolChanged),
        if(controller.isCampusSchoolDDC.selectedItem.value?.title.toString().toLowerCase() == "yes")
          GeneralTextField(tfManager: controller.noOfMergeSchoolTFM),
        MultiSelectionCheckbox(controller: controller.isClusterHubSchoolMSC),
        if(controller.isClusterHubSchoolMSC.isYesSelected)
          Column(
            children: [
              GeneralTextField(tfManager: controller.noOfFeedersTFM),
              GeneralTextField(tfManager: controller.nameOfCHTTFM),
              MultiSelectionCheckbox(controller: controller.isCHTGazzetedOfficerMSC),
            ],
          ),
        _adjacentTable(),
        CustomSectionHeader(title: 'Total No. of surrounding Sindh Education Foundation (SEF) & Private schools within distance of 1.5 K.M'),
        GeneralTextField(tfManager: controller.noOfSEFSchoolTFM),
        GeneralTextField(tfManager: controller.noOfPrivateSchoolTFM),
        CustomSectionHeader(title: 'School Adoption Detail'),
        MultiSelectionCheckbox(controller: controller.isAdoptedSchoolMSC),
        if(controller.isAdoptedSchoolMSC.isYesSelected)
          Column(
            children: [
              MultiSelectionCheckbox(controller: controller.whoIsSchoolAdopterMSC),
              GeneralTextField(tfManager: controller.nameOfAdopterTFM),
              GeneralTextField(tfManager: controller.numberOfAdopterTFM),
              GeneralDatePickerField(dateManager: controller.dateOfAdopterDTM)
            ],
          ),

      ]),
    );
  }

  Widget _adjacentTable() {
    return Column(
      children: [
        CustomSectionHeader(title: 'List of surrounding Government schools same premises OR Adjacent schools OR where distance within 500 meters (Half Kilometer)'),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: kLightGreyColor,
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Obx(
                  ()=> Column(
                      children: [
                        ...controller.adjacentSchools.asMap().entries.map((entry) {
                          AdjacentSchoolModel row = entry.value;
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                margin: EdgeInsets.symmetric(vertical: 4),
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: kWhiteColor,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: kPrimaryAccentColor, width: 1),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(flex:2, child: GeneralTextField(tfManager: row.semisCodeTFM, onChange: (v)=> row.schoolName=v)),
                                        Flexible(flex:3, child: GeneralTextField(tfManager: row.schoolNameTFM,onChange: (v)=> row.semisCode=v)),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(flex:2, child: GeneralDropdown(controller: row.typeDDC,onItemChanged: (v)=> row.type=v.title)),
                                        Flexible(flex:1, child: GeneralTextField(readOnly:row.type=='Within 500 Meters', tfManager: row.distanceTFM,onChange: (v)=> row.distance=v)),
                                      ],
                                    )

                                  ],
                                ),
                              ),
                              Positioned(
                                right: -20,
                                top: -15,
                                child: IconButton(
                                  icon: Icon(Icons.cancel_rounded, color: kRequiredRedColor),
                                  onPressed: () {
                                    controller.adjacentSchools.removeAt(entry.key);
                                  },
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
              ),
            ),
        GeneralButton(
          text: "Add",
          fontSize: 12,
          color: kPrimaryColor,
          radiusLeft: 10,
          radiusRight: 10,
          width: 100,
          height: 40,
          onPressed: () {
            controller.adjacentSchools.add(AdjacentSchoolModel(
              id: '',
              semisCode: '',
              schoolName: '',
              type: '',
              distance: '',
            ));
          },
        )
      ],
    );
  }



}