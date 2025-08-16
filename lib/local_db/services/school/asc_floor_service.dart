import 'package:rsu_mobile/local_db/entities/school/asc_entity.dart';
import 'package:rsu_mobile/local_db/services/school/asc_section_b_floor_service.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_a_model.dart';
import 'package:rsu_mobile/models/asc_model.dart';

import '../../../models/asc_form/asc_section_g_model.dart';
import '../../../models/asc_form/asc_section_h_model.dart';
import '../../../models/asc_form/asc_section_b_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../rsu_database.dart';
import 'asc_g_section_floor_service.dart';
import 'asc_section_floor_service.dart';
import 'asc_section_a_floor_service.dart';
import 'asc_section_i_floor_service.dart';

/// Created By: Bilawal Mehmood Created on 14-Aug-2025
class ASCFloorService {
  static final ASCFloorService _instance = ASCFloorService._private();

  ASCFloorService._private();

  factory ASCFloorService() {
    return _instance;
  }

  Future<dynamic> fetchAllASCList() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    try {
      final ascEntities = await database.ascDao.findAllASCList();
      final loadedASCList = <ASCModel>[];

      for (final ascEntity in ascEntities) {
        final ascObject = ASCModel.fromEntity(ascEntity);


        //TODO: Load other related entities if needed
        // Load General Information (GI)
        final giEntity = await AscSectionAFloorService().getASCSectionAByASCId(ascId: ascEntity.id!);
        if (giEntity != null) {
          ascObject.ascSectionA = giEntity;
        }
        // Add the ASCModel to the list
        final ascSectionBEntity = await AscSectionBFloorService().getAscSectionBByASCId(ascId: ascEntity.id!);
        if (ascSectionBEntity != null) {
          ascObject.ascSectionB = ascSectionBEntity;
        }

        // Load Section G
        final sectionGEntity = await AscSectionGFloorService().getAscSectionGByASCId(ascId: ascEntity.id!,);
        if (sectionGEntity != null) {
          ascObject.ascSectionG = sectionGEntity;
          Log.debug('Loaded AscSectionG for ASC ID ${ascEntity.id}\n ${ascObject.ascSectionG.victimOfAttack}', tag: 'ASCFloorService fetchAllASCList',);
        }


        // Load Section H
        final sectionHEntity = await SectionHFloorService().getSectionHByASCId(ascId: ascEntity.id!,);
        if (sectionHEntity != null) {
          ascObject.sectionHModel = sectionHEntity;
          Log.debug('Loaded Section H for ASC ID ${ascEntity.id}', tag: 'inside ASCFloorService fetchAllASCList',);
        }

        // Load Section I
        final sectionIEntity = await AscSectionIFloorService().getAscSectionIByASCId(ascId: ascEntity.id!);
        if (sectionIEntity != null) {
          ascObject.ascSectionI = sectionIEntity;
          Log.debug('Loaded Section I for ASC ID ${ascEntity.id}', tag: 'inside ASCFloorService fetchAllASCList',);
        }

        loadedASCList.add(ascObject);
      }

      return loadedASCList;
    } catch (e) {
      return 'Error loading ASC: ${e.toString()}';
    }
  }

  Future<String> clearDatabase() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    try {
      await database.ascDao.clearAllData();
      return 'Database cleared successfully!';
    } catch (e) {
      return 'Error clearing database: ${e.toString()}';
    }
  }

  Future<int> saveASC({required ASCModel asc}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();

    //TODO First save all related entities
    // asc.generalInformation.id = await database.giDao.insertGI(asc.generalInformation.toEntity());

    final ascEntity = ASCEntity(
      null, // auto-generated id
      asc.currentSectionId,
    );
    return await database.ascDao.insertASC(ascEntity);
  }

  Future<ASCModel> getASCById({required int ascId}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    final ascEntity = await database.ascDao.findASCById(ascId);

    if (ascEntity == null) {
      return ASCModel();
    }

    //TODO Load all related entities
    final gi = await AscSectionAFloorService().getASCSectionAByASCId(ascId: ascEntity.id!);
    final ascSectionB = await AscSectionBFloorService().getAscSectionBByASCId(ascId: ascEntity.id!);
    final sg = await AscSectionGFloorService().getAscSectionGByASCId(ascId: ascEntity.id!);
    final sh = await SectionHFloorService().getSectionHByASCId(ascId: ascEntity.id!);

    ASCModel ascModel = ASCModel()
      ..id = ascId
      ..currentSectionId = ascEntity.currentSectionId
      ..ascSectionA = gi ?? AscSectionAModel()
      ..ascSectionG = sg ?? AscSectionGModel()
      ..ascSectionB = ascSectionB ?? AscSectionBModel()
      ..sectionHModel = sh ?? SectionHModel();

    Log.debug('On Submit: ${ascModel.toJson()}', tag: 'FLOOR');

    return ascModel;
  }

  Future<List<ASCModel>> getAllASCList() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    final ascList = await database.ascDao.findAllASCList();

    final List<ASCModel> ascModels = [];

    for (var asc in ascList) {
      ascModels.add(await getASCById(ascId: asc.id!));
    }

    return ascModels;
  }

  Future<int> createEmptyASCAndReturnId() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    final ascEntity = ASCEntity(null, 0);
    return await database.ascDao.insertASC(ascEntity);
  }

  Future<void> updateASCInDatabase(ASCModel ascModel) async {
    if (ascModel.id == null) return;
    try {
      final database = await AppDBClient().initializeDB();
      final ascEntity = ASCEntity(
        ascModel.id,
        ascModel.currentSectionId
      );
      await database.ascDao.updateASC(ascEntity);
    } catch (e) {
      Log.debug('---------------Failed to update survey: $e',tag: "inside survey floor service update record process");
      rethrow;
    }
  }

  Future<void> deleteASCById(int ascId) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    await database.ascDao.deleteASCById(ascId);
  }
}
