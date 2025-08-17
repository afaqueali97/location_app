import 'package:rsu_mobile/local_db/entities/school/asc_entity.dart';
import 'package:rsu_mobile/local_db/services/school/asc_section_b_floor_service.dart';
import 'package:rsu_mobile/local_db/services/school/asc_section_d_floor_service.dart';
import 'package:rsu_mobile/local_db/services/school/asc_section_e_floor_service.dart';
import 'package:rsu_mobile/local_db/services/school/asc_section_c_floor_service.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_a_model.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_c_model.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_i_model.dart';
import 'package:rsu_mobile/models/asc_model.dart';

import '../../../models/asc_form/asc_section_f_model.dart';
import '../../../models/asc_form/asc_section_g_model.dart';
import '../../../models/asc_form/asc_section_h_model.dart';
import '../../../models/asc_form/asc_section_b_model.dart';
import '../../../utils/log.dart';
import '../../app_db_client.dart';
import '../../rsu_database.dart';
import 'asc_g_section_floor_service.dart';
import 'asc_section_f_floor_service.dart';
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
        ASCModel ascObject = ASCModel.fromEntity(ascEntity);

        //TODO: Load other related entities if needed
        // Load General Information (GI)
        final ascSectionAModel = await AscSectionAFloorService().getASCSectionAByASCId(ascId: ascEntity.id!);
        if (ascSectionAModel != null) {
          ascObject.ascSectionA = ascSectionAModel;
        }
        // Add the ASCModel to the list
        final ascSectionBModel = await AscSectionBFloorService().getAscSectionBByASCId(ascId: ascEntity.id!);
        if (ascSectionBModel != null) {
          ascObject.ascSectionB = ascSectionBModel;
        }

        final ascSectionCEntity = await AscSectionCFloorService().getSectionCModelByASCId(ascId: ascEntity.id!);
        if (ascSectionCEntity != null) {
          ascObject.sectionCModel = ascSectionCEntity;
        }

        // Load Section F
        final ascSectionFModel = await AscSectionFFloorService().getAscSectionFByASCId(ascId: ascEntity.id!);
        if (ascSectionFModel != null) {
          ascObject.ascSectionF = ascSectionFModel;
        }

        // Load Section G
        final ascSectionGModel = await AscSectionGFloorService().getAscSectionGByASCId(ascId: ascEntity.id!,);
        if (ascSectionGModel != null) {
          ascObject.ascSectionG = ascSectionGModel;
          Log.debug('Loaded AscSectionG for ASC ID ${ascEntity.id}\n ${ascObject.ascSectionG.victimOfAttack}', tag: 'ASCFloorService fetchAllASCList',);
        }


        // Add the Section D to Model
        ascObject.ascSectionDModel = await AscSectionDFloorService().getAscSectionDByASCId(ascId: ascEntity.id!);

        // Add the Section E to Model
        ascObject.ascSectionEModel = await AscSectionEFloorService().getAscSectionEByASCId(ascId: ascEntity.id!);

        // Load Section H
        final ascSectionHModel = await SectionHFloorService().getSectionHByASCId(ascId: ascEntity.id!,);
        if (ascSectionHModel != null) {
          ascObject.sectionHModel = ascSectionHModel;
          Log.debug('Loaded Section H for ASC ID ${ascEntity.id}', tag: 'inside ASCFloorService fetchAllASCList',);
        }

        // Load Section I
        final ascSectionIModel = await AscSectionIFloorService().getAscSectionIByASCId(ascId: ascEntity.id!);
        if (ascSectionIModel != null) {
          ascObject.ascSectionI = ascSectionIModel;
        }

        loadedASCList.add(ascObject);
      }

      return loadedASCList;
    } catch (e) {
      return 'Error loading ASC: ${e.toString()}';
    }
  }

  Future<String> _clearDatabase() async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    try {
      await database.ascDao.clearAllData();
      return 'Database cleared successfully!';
    } catch (e) {
      return 'Error clearing database: ${e.toString()}';
    }
  }

  Future<int> _saveASC({required ASCModel asc}) async {
    final RSUDatabase database = await AppDBClient().initializeDB();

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
    ASCModel ascModel = ASCModel.fromEntity(ascEntity);

    ascModel.ascSectionDModel = await AscSectionDFloorService().getAscSectionDByASCId(ascId: ascId);
    ascModel.ascSectionEModel = await AscSectionEFloorService().getAscSectionEByASCId(ascId: ascEntity.id!);


    final ascSectionA = await AscSectionAFloorService().getASCSectionAByASCId(ascId: ascEntity.id!);
    final ascSectionB = await AscSectionBFloorService().getAscSectionBByASCId(ascId: ascEntity.id!);
    final ascSectionCModel = await AscSectionCFloorService().getSectionCModelByASCId(ascId: ascEntity.id!);
    final ascSectionG = await AscSectionGFloorService().getAscSectionGByASCId(ascId: ascEntity.id!);
    final ascSectionF = await AscSectionFFloorService().getAscSectionFByASCId(ascId: ascEntity.id!);
    final ascSectionH = await SectionHFloorService().getSectionHByASCId(ascId: ascEntity.id!);
    final ascSectionI = await AscSectionIFloorService().getAscSectionIByASCId(ascId: ascEntity.id!);

    ascModel.ascSectionA = ascSectionA ?? AscSectionAModel();
    ascModel.ascSectionB = ascSectionB ?? AscSectionBModel();
    ascModel.sectionCModel = ascSectionCModel ?? AscSectionCModel();
    ascModel.ascSectionG = ascSectionG ?? AscSectionGModel();
    ascModel.ascSectionF = ascSectionF ?? AscSectionFModel();
    ascModel.sectionHModel = ascSectionH ?? SectionHModel();
    ascModel.ascSectionI = ascSectionI ?? AscSectionIModel();

   return ascModel;
  }

  Future<List<ASCModel>> _getAllASCList() async {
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
      await database.ascDao.updateASC(ascModel.toEntity());
    } catch (_) {}
  }

  //Todo : Delete ASC Section here
  Future<void> deleteASCById(int ascId) async {
    final RSUDatabase database = await AppDBClient().initializeDB();
    await database.ascDao.deleteASCById(ascId);
    // Delete related sections
    await database.ascSectionADao.deleteASCSectionAById(ascId);
    await database.ascSectionBDao.deleteAscSectionBById(ascId);
    await database.ascSectionCDao.deleteCFById(ascId);
    await database.ascSectionDDao.deleteAscSectionDByAscId(ascId);
    await database.ascSectionEDao.deleteAscSectionEByAscId(ascId);
    await database.ascSectionFDao.deleteAscSectionFById(ascId);
    await database.ascSectionGDao.deleteAscSectionGById(ascId);
    await database.ascSectionIDao.deleteAscSectionIById(ascId);
  }
}
