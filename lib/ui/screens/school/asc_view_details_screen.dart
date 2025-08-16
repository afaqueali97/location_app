import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/school/asc_view_details_screen_controller.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_a_model.dart';
import '../../../utils/colors.dart';
import '../../widgets/custom_scaffold.dart';
import '../../widgets/custom_steps_widget.dart';

class AscViewDetailsScreen extends GetView<AscViewDetailsScreenController> {
  const AscViewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "ASC Details",
      scaffoldKey: controller.scaffoldKey,
      body: _getBody(),
    );
  }

  Widget _getBody() {
    return Obx(
          () =>  Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomStepsWidget(
            currentStep: controller.currentSection.value,
            totalSteps: controller.sections,
            horizontalMargin: 8,
            verticalMargin: 0,
            onTapStep: (index) {controller.onTapStep(index);},
          ),
          SizedBox(height: Get.height * 0.03),
          SizedBox(height: Get.height * 0.63,
            child: SingleChildScrollView(
              child: _getCurrentSection(),
            ),
          ),
        ],
      ),
    );
  }

  // here is code which is calling all sections based on sectionIndex
  Widget _getCurrentSection(){
    switch(controller.currentSection.value){
      case 0: return _buildASCSectionADetails(controller.ascModel.ascSectionA);
      default:
        return Text('ASC [${controller.sections[controller.currentSection.value].id}] Section is Not Created');
    }
  }

  // individual section widgets
  Widget _buildASCSectionADetails(AscSectionAModel aModel) {
    return aModel.isEmpty ? Text(
      "No General Information form has been submitted yet",
      style: TextStyle(color: kPrimaryColor, fontSize: 14),
    ) : Container(
      margin: EdgeInsets.only(left: 10),
      child: Column(
        children: [
          _buildDetailRow('Form Filling / Visit Date and Time', aModel.visitDate),
          _buildDetailRow('Year', aModel.year),
          _buildDetailRow('SEMIS Code / Tracking ID', aModel.semisCode),
          _buildDetailRow('Lon(E)', aModel.longitude),
          _buildDetailRow('Lat(N)', aModel.latitude),
          _buildDetailRow('Year of Establishment',aModel.yearOfEstablishment ),
          _buildDetailRow('Cluster Code', aModel.clusterCode),
          _buildDetailRow('School Name with Prefix as per SEMIS Record', aModel.schoolNamePrefix),
          _buildDetailRow('Phone', aModel.phone),
          _buildDetailRow('Present Address', aModel.presentAddress),
          _buildDetailRow('Deh', aModel.deh),
          _buildDetailRow('Village / Mohalla', aModel.village),
          _buildDetailRow('Tappa', aModel.tappa),
          _buildDetailRow('Region', aModel.region),
          _buildDetailRow('School Administration',aModel.schoolAdministration ),
          _buildDetailRow('National Assembly(NA)', aModel.nationalAssembly),
          _buildDetailRow('Provincial Assembly(PS)', aModel.provincialAssembly),
          _buildDetailRow('Valid 9 Digit SEMIS code Displayed on Main Gate or Visible Location?', aModel.visibleLocation),
          _buildDetailRow('Location', aModel.location),
          _buildDetailRow('School located in which area', aModel.schoolLocation),
          _buildDetailRow('Level', aModel.level),
          _buildDetailRow('Gender / Category', aModel.gender),
          _buildDetailRow('Shift',aModel.shift),
          _buildDetailRow('Status Detail',aModel.schoolDetail),
          _buildDetailRow('Is this Branch School ?', aModel.isBranchSchool),
          _buildDetailRow('Is this a Campus School?', aModel.isCampusSchool),
          _buildDetailRow('Is This a Cluster Hub School?', aModel.isClusterHubSchool),
          _buildDetailRow('No. of SEF School(s)', aModel.noOfSEFSchool),
          _buildDetailRow('No. of Private School(s)', aModel.noOfPrivateSchool),
          _buildDetailRow('Is this an adopted School?', aModel.isAdoptedSchool),
         ]
      ),
    );
  }

  // This is general row which is being used in each section
  Widget _buildDetailRow(String label, String value,
      {String location = "", double dividerThickness = 1,bool isHeading = false}) {
    return Container(
      margin: EdgeInsets.only(left: 10),
      child: Column(
        children: [
          SizedBox(height: 5),
          Row( crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text('$label:', style: TextStyle(color: kGreyColor, fontSize: 14, fontWeight: isHeading?FontWeight.w800:FontWeight.w400),),
              ),
              Expanded(
                child: Text(value.isEmpty ? "N/A" : value, style: TextStyle(fontSize: 14, fontWeight: isHeading?FontWeight.w800:FontWeight.w400),),
              ),
              Visibility(
                visible: location.isNotEmpty,
                child: Expanded(
                  child: Text(location.isEmpty ? "N/A" : location, style: TextStyle(fontSize: 14,fontWeight: isHeading?FontWeight.w800:FontWeight.w400),),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Divider(
            indent: 1,
            endIndent: 15,
            thickness: dividerThickness,
            color: kGreyColor,
          ),
        ],
      ),
    );
  }

}
