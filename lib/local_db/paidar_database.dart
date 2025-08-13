/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'dart:async';

import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/dao/metadata/metadata_dao.dart';
import 'package:rsu_mobile/local_db/dao/person_dao.dart';
import 'package:rsu_mobile/local_db/dao/wash/wash_dao.dart';
import 'package:rsu_mobile/local_db/dao/wash/wash_info_dao.dart';
import 'package:rsu_mobile/local_db/entities/person_entity.dart';
import 'package:rsu_mobile/local_db/entities/wash/wash_info_entity.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'dao/wash/wash_senitation_dao.dart';
import 'dao/wash/wash_water_dao.dart';
import 'entities/metadata/metadata_entity.dart';
import 'entities/wash/wash_entity.dart';
import 'entities/wash/wash_senitation_entity.dart';
import 'entities/wash/wash_water_entity.dart';

part 'paidar_database.g.dart'; // the generated code will be there

@Database(version: 1, entities: [
  PersonEntity,
  WashEntity,
  WashInfoEntity,
  MetadataEntity,
  WashWaterEntity,
  WashSanitationEntity
])
abstract class PaidarDatabase extends FloorDatabase {
  PersonDao get personDao;
  WashDao get washDao;
  WashInfoDao get washInfoDao;
  MetadataDao get metadataDao;
  WashWaterDao get washWaterDao;
  WashSanitationDao get washSanitationDao;
}
