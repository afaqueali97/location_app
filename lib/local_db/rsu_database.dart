/// Created By: Amjad Jamali Created on 13-Aug-2025

import 'dart:async';

import 'package:floor/floor.dart';
import 'package:rsu_mobile/local_db/dao/metadata/metadata_dao.dart';
import 'package:rsu_mobile/local_db/dao/person_dao.dart';
import 'package:rsu_mobile/local_db/dao/school/asc_dao.dart';
import 'package:rsu_mobile/local_db/dao/school/asc_section_c_dao.dart';
import 'package:rsu_mobile/local_db/dao/school/asc_section_a_dao.dart';
import 'package:rsu_mobile/local_db/dao/school/asc_section_d_dao.dart';
import 'package:rsu_mobile/local_db/dao/school/asc_section_e_dao.dart';
import 'package:rsu_mobile/local_db/entities/person_entity.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_d_entity.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_f_entity.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'dao/school/asc_section_f_dao.dart';
import 'dao/school/asc_section_g_dao.dart';
import 'dao/school/asc_section_h_dao.dart';
import 'dao/school/asc_section_b_dao.dart';
import 'dao/school/asc_section_i_dao.dart';
import 'dao/school/image_dao.dart';
import 'entities/metadata/metadata_entity.dart';
import 'entities/school/asc_section_b_entity.dart';
import 'entities/school/asc_entity.dart';
import 'entities/school/asc_section_c_entity.dart';
import 'entities/school/asc_section_e_entity.dart';
import 'entities/school/asc_section_g_entity.dart';
import 'entities/school/asc_section_h_entity.dart';
import 'entities/school/asc_section_a_entity.dart';
import 'entities/school/asc_section_i_entity.dart';
import 'entities/school/image_entity.dart';

part 'rsu_database.g.dart'; // the generated code will be there

@Database(version: 1, entities: [
  PersonEntity,
  ASCEntity,
  AscSectionAEntity,
  AscSectionBEntity,
  AscSectionCEntity,
  AscSectionDEntity,
  AscSectionEEntity,
  AscSectionFEntity,
  AscSectionGEntity,
  SectionHEntity,
  AscSectionIEntity,
  MetadataEntity,
  ImageEntity,
])
abstract class RSUDatabase extends FloorDatabase {
  PersonDao get personDao;
  ASCDao get ascDao;
  ASCSectionADao get ascSectionADao;
  AscSectionBDao get ascSectionBDao;
  AscSectionCDao get ascSectionCDao;
  AscSectionDDao get ascSectionDDao;
  AscSectionEDao get ascSectionEDao;
  AscSectionFDao get ascSectionFDao;
  AscSectionGDao get ascSectionGDao;
  SectionHDao get sectionHDao;
  AscSectionIDao get ascSectionIDao;
  MetadataDao get metadataDao;
  ImageDao get imageDao;
}
