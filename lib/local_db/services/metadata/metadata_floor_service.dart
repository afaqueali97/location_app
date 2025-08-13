import 'package:rsu_mobile/local_db/entities/metadata/metadata_entity.dart';
import 'package:rsu_mobile/local_db/paidar_database.dart';
import 'package:rsu_mobile/models/item_model.dart';
import '../../app_db_client.dart';

class MetadataFloorService {

  static final MetadataFloorService _instance =  MetadataFloorService._private();

  MetadataFloorService._private();
  late PaidarDatabase database;

  factory MetadataFloorService() {
    return _instance;
  }

  Future<void> saveAllMetadata({required List<ItemModel> metadataList, required String type}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    for(ItemModel metadata in metadataList) {
      await database.metadataDao.insertMetadata(metadata.toMetadataEntity(type));
    }
  }
  Future<void> saveMetadata({required ItemModel metadata,required String type}) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    await database.metadataDao.insertMetadata(metadata.toMetadataEntity(type));
  }

  Future<void> deleteAllMetadata(String type) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    await database.metadataDao.deleteAllMetadata(type);

  }
  Future<List<ItemModel>> getAllMetadata(String type) async {
    final PaidarDatabase database = await AppDBClient().initializeDB();
    List<MetadataEntity> metadataList = await database.metadataDao.getAllMetadata(type);
    return metadataList.map((metadata) => ItemModel.fromMetadataEntity(metadata)).toList();
  }

  Future<ItemModel> getMetadataById({required String type, required  String id}) async{
    final PaidarDatabase database = await AppDBClient().initializeDB();
    ItemModel metadata= ItemModel.empty();
    MetadataEntity? metadataEntity=await database.metadataDao.getMetadataById(type,id);
    if(metadataEntity != null){
      return ItemModel.fromMetadataEntity(metadataEntity);
    }
    return metadata;
  }

  Future<List<ItemModel>> getMetadataByParentId({required String type, required String parentId}) async {
    List<ItemModel> metadataList = await getAllMetadata(type);
    return metadataList.where((element) => element.subtitle == parentId).toList();
  }

  // Districts Floor services

  Future<void> saveAllDistricts({required List<ItemModel> districtList}) async {
    await saveAllMetadata(metadataList: districtList, type: 'district');
  }
  Future<void> saveDistrictToFloor({required ItemModel district}) async {
    await saveMetadata(metadata: district, type: 'district');
  }

  Future<void> deleteAllDistricts() async {
    await deleteAllMetadata('district');
  }
  Future<List<ItemModel>> getAllDistricts() async {
    return await getAllMetadata('district');
  }

  Future<ItemModel> getDistrictById({required  String districtId}) async{
    return await getMetadataById(id: districtId, type: 'district');
  }

  Future<List<ItemModel>> getDistrictsByDivisionId({required String divisionId}) async {
    return await getMetadataByParentId(parentId: divisionId, type: 'district');
  }

  // Taluka Floor services

  Future<void> saveAllTalukas({required List<ItemModel> talukaList}) async {
    await saveAllMetadata(metadataList: talukaList, type: 'taluka');
  }
  Future<void> saveTalukaToFloor({required ItemModel taluka}) async {
    await saveMetadata(metadata: taluka, type: 'taluka');
  }

  Future<void> deleteAllTalukas() async {
    await deleteAllMetadata('taluka');

  }
  Future<List<ItemModel>> getAllTalukas() async {
    return await getAllMetadata('taluka');
  }

  Future<List<ItemModel>> getTalukaByDistrictId({required  String districtId}) async{
    return await getMetadataByParentId(parentId: districtId.replaceAll('-district', ''), type: 'taluka');
  }

  // UCs Floor services

  Future<void> saveUCToFloor({required ItemModel uc}) async {
    await saveMetadata(metadata: uc, type: 'uc');
  }

  Future<void> saveAllUCs({required List<ItemModel> ucList}) async {
    await saveAllMetadata(metadataList: ucList, type: 'uc');
    // }
  }

  Future<void> deleteAllUCts() async {
    await deleteAllMetadata('uc');
  }
  Future<List<ItemModel>> getAllUCs() async {

    return await getAllMetadata('uc');
  }

  Future<List<ItemModel>> getUCListByTalukaId({required  String talukaId}) async{
    return await getMetadataByParentId(parentId: talukaId.replaceAll('-taluka', ''), type: 'uc');
  }

  // Dehs Floor services

  Future<void> saveAllDehs({required List<ItemModel> dehList}) async {
    await saveAllMetadata(metadataList: dehList, type: 'deh');
  }
  Future<void> saveDehToFloor({required ItemModel deh}) async {
    await saveMetadata(metadata: deh, type: 'deh');
  }

  Future<void> deleteAllDehs() async {
    await deleteAllMetadata('deh');
  }
  Future<List<ItemModel>> getAllDehs() async {
    return await getAllMetadata('deh');
  }

  Future<List<ItemModel>> getDehListByUcId({required String ucId}) async {
    return await getMetadataByParentId(parentId: ucId.replaceAll('-uc', ''), type: 'deh');
  }

  Future<ItemModel>  getDehById({required  String id}) async{
    return await getMetadataById(id: id, type: 'deh');
  }

  // Villages Floor services

  Future<void> saveAllVillages({required List<ItemModel> villageList}) async {
    await saveAllMetadata(metadataList: villageList, type: 'village');
  }
  Future<void> saveVillageToFloor({required ItemModel village}) async {
    await saveMetadata(metadata: village, type: 'village');
  }

  Future<void> deleteAllVillages() async {
    await deleteAllMetadata('village');

  }
  Future<List<ItemModel>> getAllVillages() async {
    return await getAllMetadata('village');
  }

  Future<List<ItemModel>> getVillageListByDehId({required  String dehId}) async{
    return await getMetadataByParentId(parentId: dehId.replaceAll('-deh', ''), type: 'village');
  }

}
