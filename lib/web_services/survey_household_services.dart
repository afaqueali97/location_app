import 'http_client.dart';

class SurveyHouseholdServices{

  static final SurveyHouseholdServices _instance = SurveyHouseholdServices._internal();
  SurveyHouseholdServices._internal(){
    _httpClient = HTTPClient();
  }
  factory SurveyHouseholdServices()=>_instance;

  late HTTPClient _httpClient;

  // Future<String> saveHouseholdSurvey({required SurveyModel surveyModel}) async {
  //   surveyModel.hc.surveyHouseImage= await ImagesFloorService().getImageById(surveyModel.hc.id.toString()) ?? ImageModel.empty();
  //   String houseImagePath = surveyModel.hc.surveyHouseImage.id.isNotEmpty?surveyModel.hc.surveyHouseImage.filePath:'';
  //
  //   Log.debug("${surveyModel.toJson()}", tag: "Survey toJson");
  //   ResponseModel responseModel = await _httpClient.postMultipartRequest(
  //       url: kSaveHouseholdSurveyCombinedURL,
  //       fields: surveyModel.toJson(),
  //       files: {'cnic_image':surveyModel.hh.cnicImage.filePath,'home_image':houseImagePath,}
  //   );
  //   return responseModel.statusDescription;
  // }

}