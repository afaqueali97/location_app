
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/models/response_model.dart';
import 'package:rsu_mobile/models/version_check_model.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/web_services/service_urls.dart';
import '../local_db/services/metadata/metadata_floor_service.dart';
import 'http_client.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class GeneralService {
  late HTTPClient _httpClient;

  GeneralService._internal() {
    _httpClient = HTTPClient();
  }

  factory GeneralService() {
    return _instance;
  }
  static final GeneralService _instance = GeneralService._internal();

  Future<VersionCheckModel> getVersionData() async {
    ResponseModel responseModel = await _httpClient.getRequest(url: kVersionCheckURL,requireToken: false);
    if (responseModel.statusCode == 200 && responseModel.data!=null && responseModel.data.isNotEmpty) {
      VersionCheckModel versionCheckModel = VersionCheckModel.fromJson(responseModel.data is List  ? responseModel.data.first : responseModel.data);
      return versionCheckModel;
    } else {
      return VersionCheckModel.empty();
    }
  }

  Future<List<ItemModel>> getDistrictList({String divisionId = ''}) async {
    List<ItemModel> districts = await MetadataFloorService().getAllDistricts();
    if(districts.isNotEmpty) return districts;
    ResponseModel responseModel = await _httpClient.getRequest(url: kGetDistrictListURL, params: {if (divisionId.isNotEmpty) 'division_id': divisionId});
    if (responseModel.data != null && responseModel.data is List) {
      for (var district in responseModel.data) {
        districts.add(ItemModel('${district['district_id'] ?? ''}', district['district_name'] ?? '', subtitle:'${district['division_id'] ?? ''}'));
      }
    }else if(DummyData.debugMode){
      districts = DummyData.getDistrictsData;
    }else{
       districts = await MetadataFloorService().getAllDistricts();
    }
    return districts;
  }

  Future<List<ItemModel>> getTalukaList({String districtId = ''}) async {
    List<ItemModel> tehsilList =  await MetadataFloorService().getTalukaByDistrictId(districtId: districtId);
    if(tehsilList.isNotEmpty) return tehsilList;
    ResponseModel responseModel = await _httpClient.getRequest(url: kGetTalukaListByDistrictIdURL, params: {if (districtId.isNotEmpty) 'district_id': districtId});
    if ( responseModel.data != null && responseModel.data is List) {
      for (var taluka in responseModel.data) {
        tehsilList.add(ItemModel('${taluka['tehsil_id'] ?? ''}', taluka['tehsil_name'] ?? '', subtitle: '${taluka['district_id'] ?? ''}'));
      }
    }else if(DummyData.debugMode){
      tehsilList = DummyData.getTalukasData;
    }else{
      tehsilList =  await MetadataFloorService().getTalukaByDistrictId(districtId: districtId);
    }
    return tehsilList;
  }


  Future<List<ItemModel>> getUCList({String tehsilId = ''}) async {
    List<ItemModel> ucData = await MetadataFloorService().getUCListByTalukaId(talukaId: tehsilId);
    if(ucData.isNotEmpty) return ucData;
      ResponseModel responseModel = await _httpClient.getRequest(url: kGetUnionCouncilListByTalukaIdURL, params: {if (tehsilId.isNotEmpty) 'tehsil_id': tehsilId});
      if (responseModel.data != null && responseModel.data is List) {
        for (var uc in responseModel.data) {
          ucData.add(ItemModel('${uc['uc_id'] ?? ''}', uc['uc_name'] ?? '', subtitle: '${uc['tehsil_id'] ?? ''}'));
        }
      }else if(DummyData.debugMode){
        ucData = DummyData.getUCData;
      }else{
        ucData = await MetadataFloorService().getUCListByTalukaId(talukaId: tehsilId);
      }
    return ucData;
  }


  Future<List<ItemModel>> getDehList({String ucId = ''}) async {
    List<ItemModel> dehData = await MetadataFloorService().getAllDehs();
    if(dehData.isNotEmpty) return dehData;
      ResponseModel responseModel = await _httpClient.getRequest(url: kGetDehListByUCIdURL, params: {if (ucId.isNotEmpty) 'uc_id': ucId});
      if (responseModel.data != null && responseModel.data is List ) {
        for (var deh in responseModel.data) {
          dehData.add(ItemModel("${deh['deh_id'] ?? ''}", deh['deh_name'] ?? '', subtitle: '${deh['uc_id'] ?? ''}'));
        }
      }else if(DummyData.debugMode){
        dehData = DummyData.getDehData;
      }else{
        dehData = await MetadataFloorService().getDehListByUcId(ucId: ucId);
      }
    return dehData;
  }

  Future<List<ItemModel>> getVillageList({String dehId = ''}) async {
    List<ItemModel> villageData =  await MetadataFloorService().getVillageListByDehId(dehId: dehId);
    if(villageData.isNotEmpty) return villageData;
      ResponseModel responseModel = await _httpClient.getRequest(url: kGetVillageListByUcIdURL, params: {if (dehId.isNotEmpty) 'deh_id': dehId});
      if ( responseModel.data != null && responseModel.data is List) {
        for (var uc in responseModel.data) {
          villageData.add(ItemModel("${uc['village_id'] ?? ''}", uc['village_name'] ?? '', subtitle: '${uc['deh_id'] ?? ''}'));
        }
      }else if(DummyData.debugMode){
        villageData = DummyData.getVillageData;
      }
    return villageData;
  }


}
