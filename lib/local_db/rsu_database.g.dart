// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rsu_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $RSUDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $RSUDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $RSUDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<RSUDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorRSUDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $RSUDatabaseBuilderContract databaseBuilder(String name) =>
      _$RSUDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $RSUDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$RSUDatabaseBuilder(null);
}

class _$RSUDatabaseBuilder implements $RSUDatabaseBuilderContract {
  _$RSUDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $RSUDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $RSUDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<RSUDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$RSUDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$RSUDatabase extends RSUDatabase {
  _$RSUDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  PersonDao? _personDaoInstance;

  ASCDao? _ascDaoInstance;

  ASCSectionADao? _ascSectionADaoInstance;

  AscSectionBDao? _ascSectionBDaoInstance;

  AscSectionCDao? _ascSectionCDaoInstance;

  AscSectionDDao? _ascSectionDDaoInstance;

  AscSectionEDao? _ascSectionEDaoInstance;

  AscSectionFDao? _ascSectionFDaoInstance;

  AscSectionGDao? _ascSectionGDaoInstance;

  SectionHDao? _sectionHDaoInstance;

  AscSectionIDao? _ascSectionIDaoInstance;

  MetadataDao? _metadataDaoInstance;

  ImageDao? _imageDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `PersonEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `name` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `ASCEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `currentSectionId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `asc_section_a_entity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `visitDate` TEXT NOT NULL, `year` TEXT NOT NULL, `longitude` TEXT NOT NULL, `latitude` TEXT NOT NULL, `semisCode` TEXT NOT NULL, `clusterCode` TEXT NOT NULL, `schoolNamePrefix` TEXT NOT NULL, `yearOfEstablishment` TEXT NOT NULL, `phone` TEXT NOT NULL, `presentAddress` TEXT NOT NULL, `district` TEXT NOT NULL, `taluka` TEXT NOT NULL, `uc` TEXT NOT NULL, `region` TEXT NOT NULL, `village` TEXT NOT NULL, `deh` TEXT NOT NULL, `tappa` TEXT NOT NULL, `nationalAssembly` TEXT NOT NULL, `provincialAssembly` TEXT NOT NULL, `visibleLocation` TEXT NOT NULL, `location` TEXT NOT NULL, `schoolLocation` TEXT NOT NULL, `level` TEXT NOT NULL, `gender` TEXT NOT NULL, `shift` TEXT NOT NULL, `schoolAdministration` TEXT NOT NULL, `schoolDetail` TEXT NOT NULL, `isBranchSchool` TEXT NOT NULL, `isCampusSchool` TEXT NOT NULL, `isAdoptedSchool` TEXT NOT NULL, `isClusterHubSchool` TEXT NOT NULL, `adjacentSchools` TEXT NOT NULL, `noOfSEFSchool` TEXT NOT NULL, `noOfPrivateSchool` TEXT NOT NULL, `schoolDuration` TEXT NOT NULL, `majorReason` TEXT NOT NULL, `semisMainCode` TEXT NOT NULL, `noOfMergeSchool` TEXT NOT NULL, `whoIsAdopted` TEXT NOT NULL, `whoIsAdoptedOtherSpecify` TEXT NOT NULL, `adoptedName` TEXT NOT NULL, `adoptedPhone` TEXT NOT NULL, `adoptedDate` TEXT NOT NULL, `nameOfCHT` TEXT NOT NULL, `chtGazzetedOfficer` TEXT NOT NULL, `noOfFeederSchool` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `asc_section_b_entity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `totalArea` TEXT NOT NULL, `totalRooms` TEXT NOT NULL, `totalClassRooms` TEXT NOT NULL, `primary` TEXT NOT NULL, `postPrimary` TEXT NOT NULL, `sharedBuildingSemisId` TEXT NOT NULL, `buildingAvailability` TEXT NOT NULL, `buildingOwnership` TEXT NOT NULL, `buildingOwnershipOtherSpecify` TEXT NOT NULL, `isSchoolSecurityType` TEXT NOT NULL, `typeOfBuilding` TEXT NOT NULL, `buildingCondition` TEXT NOT NULL, `isSchoolMainGate` TEXT NOT NULL, `ifHasSecurity` TEXT NOT NULL, `ifHasSecurityOtherSpecify` TEXT NOT NULL, `hasRoomFacilities` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SectionCEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `electricityAvailable` TEXT NOT NULL, `reasonForNoElectricity` TEXT NOT NULL, `statusOfElectrification` TEXT NOT NULL, `electricitySource` TEXT NOT NULL, `meterDetails` TEXT NOT NULL, `noOfSolarPlates` INTEGER NOT NULL, `boundaryWallAvailable` TEXT NOT NULL, `heightOfBoundaryWall` TEXT NOT NULL, `conditionOfBoundaryWall` TEXT NOT NULL, `waterAvailable` TEXT NOT NULL, `studentToiletFacility` TEXT NOT NULL, `staffToiletFacility` TEXT NOT NULL, `functionalToiletConditions` TEXT NOT NULL, `nonFunctionalToiletReasons` TEXT NOT NULL, `rampAvailable` TEXT NOT NULL, `handWashFacility` TEXT NOT NULL, `drinkingWaterSource` TEXT NOT NULL, `drinkingWaterProvisionMode` TEXT NOT NULL, `toiletLockSystemAvailable` TEXT NOT NULL, `specialNeedsToiletAvailable` TEXT NOT NULL, `studentsCanLockToilet` TEXT NOT NULL, `soapAvailableAtHandWash` TEXT NOT NULL, `functionalStudentToilets` INTEGER NOT NULL, `nonFunctionalStudentToilets` INTEGER NOT NULL, `functionalStaffToilets` INTEGER NOT NULL, `nonFunctionalStaffToilets` INTEGER NOT NULL, `firstAidItemsAvailable` TEXT NOT NULL, `libraryBooksCount` INTEGER NOT NULL, `sportsEquipmentAvailable` TEXT NOT NULL, `treePlantationCount` INTEGER NOT NULL, `internetConnectionType` TEXT NOT NULL, `internetSignalCoverage` TEXT NOT NULL, `playGroundArea` INTEGER NOT NULL, `computerLabAvailable` TEXT NOT NULL, `computerLabAttendantAvailable` TEXT NOT NULL, `chemistryLabAvailable` TEXT NOT NULL, `chemistryLabAttendantAvailable` TEXT NOT NULL, `biologyLabAvailable` TEXT NOT NULL, `biologyLabAttendantAvailable` TEXT NOT NULL, `scienceLabAvailable` TEXT NOT NULL, `scienceLabAttendantAvailable` TEXT NOT NULL, `physicsLabAvailable` TEXT NOT NULL, `physicsLabAttendantAvailable` TEXT NOT NULL, `homeEconomicsLabAvailable` TEXT NOT NULL, `homeEconomicsLabAttendantAvailable` TEXT NOT NULL, `ictFacilityAvailable` TEXT NOT NULL, `digitalFacilityForOnlineTeaching` TEXT NOT NULL, `medicalFirstAidBox` TEXT NOT NULL, `playGround` TEXT NOT NULL, `library` TEXT NOT NULL, `sportsEquipment` TEXT NOT NULL, `treePlantation` TEXT NOT NULL, `internetConnection` TEXT NOT NULL, `mobileServiceAvailable` TEXT NOT NULL, `hostel` TEXT NOT NULL, `canteen` TEXT NOT NULL, `auditorium` TEXT NOT NULL, `noOfHostelRooms` TEXT NOT NULL, `canteenAdministratedBy` TEXT NOT NULL, `auditoriumScreenSoundSystem` TEXT NOT NULL, `blackboardsWorking` INTEGER NOT NULL, `whiteBoardsWorking` INTEGER NOT NULL, `smartBoardWorking` INTEGER NOT NULL, `noticeBoardWorking` INTEGER NOT NULL, `studentChairsSingleDeskWorking` INTEGER NOT NULL, `twoSeaterStudentDeskWorking` INTEGER NOT NULL, `threeSeaterStudentDeskWorking` INTEGER NOT NULL, `studentBenchesWorking` INTEGER NOT NULL, `teacherChairsWorking` INTEGER NOT NULL, `teacherTablesWorking` INTEGER NOT NULL, `almirahsWorking` INTEGER NOT NULL, `computersForLabWorking` INTEGER NOT NULL, `computersForOfficeWorking` INTEGER NOT NULL, `tabletSmartPhoneWorking` INTEGER NOT NULL, `laptopChromebookWorking` INTEGER NOT NULL, `fireExtinguisherWorking` INTEGER NOT NULL, `scannerWorking` INTEGER NOT NULL, `printerWorking` INTEGER NOT NULL, `multiMediaProjectorWorking` INTEGER NOT NULL, `ledTvForStudentWorking` INTEGER NOT NULL, `blackboardsRepairable` INTEGER NOT NULL, `whiteBoardsRepairable` INTEGER NOT NULL, `smartBoardRepairable` INTEGER NOT NULL, `noticeBoardRepairable` INTEGER NOT NULL, `studentChairsSingleDeskRepairable` INTEGER NOT NULL, `twoSeaterStudentDeskRepairable` INTEGER NOT NULL, `threeSeaterStudentDeskRepairable` INTEGER NOT NULL, `studentBenchesRepairable` INTEGER NOT NULL, `teacherChairsRepairable` INTEGER NOT NULL, `teacherTablesRepairable` INTEGER NOT NULL, `almirahsRepairable` INTEGER NOT NULL, `computersForLabRepairable` INTEGER NOT NULL, `computersForOfficeRepairable` INTEGER NOT NULL, `tabletSmartPhoneRepairable` INTEGER NOT NULL, `laptopChromebookRepairable` INTEGER NOT NULL, `fireExtinguisherRepairable` INTEGER NOT NULL, `scannerRepairable` INTEGER NOT NULL, `printerRepairable` INTEGER NOT NULL, `multiMediaProjectorRepairable` INTEGER NOT NULL, `ledTvForStudentRepairable` INTEGER NOT NULL, `blackboardsTotal` INTEGER NOT NULL, `whiteBoardsTotal` INTEGER NOT NULL, `smartBoardTotal` INTEGER NOT NULL, `noticeBoardTotal` INTEGER NOT NULL, `studentChairsSingleDeskTotal` INTEGER NOT NULL, `twoSeaterStudentDeskTotal` INTEGER NOT NULL, `threeSeaterStudentDeskTotal` INTEGER NOT NULL, `studentBenchesTotal` INTEGER NOT NULL, `teacherChairsTotal` INTEGER NOT NULL, `teacherTablesTotal` INTEGER NOT NULL, `almirahsTotal` INTEGER NOT NULL, `computersForLabTotal` INTEGER NOT NULL, `computersForOfficeTotal` INTEGER NOT NULL, `tabletSmartPhoneTotal` INTEGER NOT NULL, `laptopChromebookTotal` INTEGER NOT NULL, `fireExtinguisherTotal` INTEGER NOT NULL, `scannerTotal` INTEGER NOT NULL, `printerTotal` INTEGER NOT NULL, `multiMediaProjectorTotal` INTEGER NOT NULL, `ledTvForStudentTotal` INTEGER NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `asc_section_d_entity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `studentsWithBirthCertificate` TEXT NOT NULL, `studentsWithBForm` TEXT NOT NULL, `classOneWithEceLastYear` TEXT NOT NULL, `classOneWithKachiLastYear` TEXT NOT NULL, `sindhiMediumEnrollment` TEXT NOT NULL, `urduMediumEnrollment` TEXT NOT NULL, `englishMediumEnrollment` TEXT NOT NULL, `boysSindhi` TEXT NOT NULL, `girlsSindhi` TEXT NOT NULL, `totalSindhi` TEXT NOT NULL, `muslimSindhi` TEXT NOT NULL, `nonMuslimSindhi` TEXT NOT NULL, `boysUrdu` TEXT NOT NULL, `girlsUrdu` TEXT NOT NULL, `totalUrdu` TEXT NOT NULL, `muslimUrdu` TEXT NOT NULL, `nonMuslimUrdu` TEXT NOT NULL, `boysEnglish` TEXT NOT NULL, `girlsEnglish` TEXT NOT NULL, `totalEnglish` TEXT NOT NULL, `muslimEnglish` TEXT NOT NULL, `nonMuslimEnglish` TEXT NOT NULL, `urduMotherTongue` TEXT NOT NULL, `sindhiMotherTongue` TEXT NOT NULL, `repeaterBoys` TEXT NOT NULL, `repeaterGirls` TEXT NOT NULL, `totalRepeaters` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `asc_section_e_entity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `isMinorityStudentsEnrolled` TEXT NOT NULL, `minorityBoysEnrolled` TEXT NOT NULL, `minorityGirlsEnrolled` TEXT NOT NULL, `hasStudentsWithRefugee` TEXT NOT NULL, `studentsWithRefugee` TEXT NOT NULL, `hasStudentWithSeeingDifficulty` TEXT NOT NULL, `studentsWithSeeingDifficultySome` TEXT NOT NULL, `studentsWithSeeingDifficultyLot` TEXT NOT NULL, `studentsWithSeeingDifficultyAll` TEXT NOT NULL, `hasStudentsWithHearingDifficulty` TEXT NOT NULL, `studentsWithHearingDifficultySome` TEXT NOT NULL, `studentsWithHearingDifficultyLot` TEXT NOT NULL, `studentsWithHearingDifficultyAll` TEXT NOT NULL, `hasStudentsWithWalkingDifficulty` TEXT NOT NULL, `studentsWithWalkingDifficultySome` TEXT NOT NULL, `studentsWithWalkingDifficultyLot` TEXT NOT NULL, `studentsWithWalkingDifficultyAll` TEXT NOT NULL, `hasStudentsWithRememberingDifficulty` TEXT NOT NULL, `studentsWithRememberingDifficultySome` TEXT NOT NULL, `studentsWithRememberingDifficultyLot` TEXT NOT NULL, `studentsWithRememberingDifficultyAll` TEXT NOT NULL, `hasTeachersTrainedForSpecialChildren` TEXT NOT NULL, `receivedSpecialChildrenLearningMaterial` TEXT NOT NULL, `specialChildrenLearningMaterialSpecify` TEXT NOT NULL, `studentsWithAgeThree` TEXT NOT NULL, `studentsWithAgeFour` TEXT NOT NULL, `studentsWithAgeFive` TEXT NOT NULL, `studentsWithAgeSix` TEXT NOT NULL, `studentsWithAgeSeven` TEXT NOT NULL, `studentsWithAgeEight` TEXT NOT NULL, `studentsWithAgeNine` TEXT NOT NULL, `studentsWithAgeTen` TEXT NOT NULL, `studentsWithAgeEleven` TEXT NOT NULL, `studentsWithAgeTwelve` TEXT NOT NULL, `studentsWithAgeThirteen` TEXT NOT NULL, `studentsWithAgeFourteen` TEXT NOT NULL, `studentsWithAgeFifteen` TEXT NOT NULL, `studentsWithAgeSixteen` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `asc_section_f_entity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `costCenter` TEXT NOT NULL, `isSMCReceived` TEXT NOT NULL, `totalSMCFundPrice` TEXT NOT NULL, `infrastructurePrice` TEXT NOT NULL, `learningMTPrice` TEXT NOT NULL, `cleanEnvironment` TEXT NOT NULL, `totalUtilized` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `AscSectionGEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `schoolAttackedDuringYear` TEXT NOT NULL, `noOfAttacks` TEXT NOT NULL, `victimOfAttack` TEXT NOT NULL, `incidentRegisteredWithPolice` TEXT NOT NULL, `anyIncidenceOfCorporalPunishment` TEXT NOT NULL, `noOfComplaints` TEXT NOT NULL, `corporalPunishmentReported` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SectionHEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `governmentMaleTeachers` TEXT NOT NULL, `governmentFemaleTeachers` TEXT NOT NULL, `nonGovernmentMaleTeachers` TEXT NOT NULL, `nonGovernmentFemaleTeachers` TEXT NOT NULL, `totalTeachers` TEXT NOT NULL, `nonTeachingMaleStaff` TEXT NOT NULL, `nonTeachingFemaleStaff` TEXT NOT NULL, `totalNonTeachingStaff` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `asc_section_i_entity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `name` TEXT NOT NULL, `cnic` TEXT NOT NULL, `phone` TEXT NOT NULL, `email` TEXT NOT NULL, `gender` TEXT NOT NULL, `designation` TEXT NOT NULL, `designationOtherSpecify` TEXT NOT NULL, `date` TEXT NOT NULL, `dataEnumerator` TEXT NOT NULL, `isAddEnumerator` TEXT NOT NULL, `dataEnumName` TEXT NOT NULL, `dataEnumCnic` TEXT NOT NULL, `dataEnumPhone` TEXT NOT NULL, `remarks` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `MetadataEntity` (`id` TEXT NOT NULL, `parentId` TEXT NOT NULL, `name` TEXT NOT NULL, `type` TEXT NOT NULL, PRIMARY KEY (`id`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `ImageEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `asc_id` INTEGER, `imageId` TEXT NOT NULL, `path` TEXT NOT NULL, `imageData` TEXT NOT NULL, `createdBy` TEXT NOT NULL, `name` TEXT NOT NULL, `mediaType` TEXT NOT NULL, `createdAt` TEXT NOT NULL, FOREIGN KEY (`asc_id`) REFERENCES `ASCEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_asc_section_a_entity_asc_id` ON `asc_section_a_entity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_asc_section_b_entity_asc_id` ON `asc_section_b_entity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_SectionCEntity_asc_id` ON `SectionCEntity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_asc_section_d_entity_asc_id` ON `asc_section_d_entity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_asc_section_e_entity_asc_id` ON `asc_section_e_entity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_asc_section_f_entity_asc_id` ON `asc_section_f_entity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_AscSectionGEntity_asc_id` ON `AscSectionGEntity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_SectionHEntity_asc_id` ON `SectionHEntity` (`asc_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_asc_section_i_entity_asc_id` ON `asc_section_i_entity` (`asc_id`)');
        await database.execute(
            'CREATE INDEX `index_ImageEntity_asc_id` ON `ImageEntity` (`asc_id`)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  PersonDao get personDao {
    return _personDaoInstance ??= _$PersonDao(database, changeListener);
  }

  @override
  ASCDao get ascDao {
    return _ascDaoInstance ??= _$ASCDao(database, changeListener);
  }

  @override
  ASCSectionADao get ascSectionADao {
    return _ascSectionADaoInstance ??=
        _$ASCSectionADao(database, changeListener);
  }

  @override
  AscSectionBDao get ascSectionBDao {
    return _ascSectionBDaoInstance ??=
        _$AscSectionBDao(database, changeListener);
  }

  @override
  AscSectionCDao get ascSectionCDao {
    return _ascSectionCDaoInstance ??=
        _$AscSectionCDao(database, changeListener);
  }

  @override
  AscSectionDDao get ascSectionDDao {
    return _ascSectionDDaoInstance ??=
        _$AscSectionDDao(database, changeListener);
  }

  @override
  AscSectionEDao get ascSectionEDao {
    return _ascSectionEDaoInstance ??=
        _$AscSectionEDao(database, changeListener);
  }

  @override
  AscSectionFDao get ascSectionFDao {
    return _ascSectionFDaoInstance ??=
        _$AscSectionFDao(database, changeListener);
  }

  @override
  AscSectionGDao get ascSectionGDao {
    return _ascSectionGDaoInstance ??=
        _$AscSectionGDao(database, changeListener);
  }

  @override
  SectionHDao get sectionHDao {
    return _sectionHDaoInstance ??= _$SectionHDao(database, changeListener);
  }

  @override
  AscSectionIDao get ascSectionIDao {
    return _ascSectionIDaoInstance ??=
        _$AscSectionIDao(database, changeListener);
  }

  @override
  MetadataDao get metadataDao {
    return _metadataDaoInstance ??= _$MetadataDao(database, changeListener);
  }

  @override
  ImageDao get imageDao {
    return _imageDaoInstance ??= _$ImageDao(database, changeListener);
  }
}

class _$PersonDao extends PersonDao {
  _$PersonDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _personEntityInsertionAdapter = InsertionAdapter(
            database,
            'PersonEntity',
            (PersonEntity item) =>
                <String, Object?>{'id': item.id, 'name': item.name});

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<PersonEntity> _personEntityInsertionAdapter;

  @override
  Future<List<PersonEntity>> findAllPerson() async {
    return _queryAdapter.queryList('SELECT * FROM PersonEntity',
        mapper: (Map<String, Object?> row) =>
            PersonEntity(row['id'] as int?, row['name'] as String));
  }

  @override
  Future<PersonEntity?> findPersonById(int id) async {
    return _queryAdapter.query('SELECT * FROM PersonEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) =>
            PersonEntity(row['id'] as int?, row['name'] as String),
        arguments: [id]);
  }

  @override
  Future<void> insertPerson(PersonEntity person) async {
    await _personEntityInsertionAdapter.insert(
        person, OnConflictStrategy.abort);
  }
}

class _$ASCDao extends ASCDao {
  _$ASCDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _aSCEntityInsertionAdapter = InsertionAdapter(
            database,
            'ASCEntity',
            (ASCEntity item) => <String, Object?>{
                  'id': item.id,
                  'currentSectionId': item.currentSectionId
                }),
        _aSCEntityUpdateAdapter = UpdateAdapter(
            database,
            'ASCEntity',
            ['id'],
            (ASCEntity item) => <String, Object?>{
                  'id': item.id,
                  'currentSectionId': item.currentSectionId
                }),
        _aSCEntityDeletionAdapter = DeletionAdapter(
            database,
            'ASCEntity',
            ['id'],
            (ASCEntity item) => <String, Object?>{
                  'id': item.id,
                  'currentSectionId': item.currentSectionId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<ASCEntity> _aSCEntityInsertionAdapter;

  final UpdateAdapter<ASCEntity> _aSCEntityUpdateAdapter;

  final DeletionAdapter<ASCEntity> _aSCEntityDeletionAdapter;

  @override
  Future<List<ASCEntity>> findAllASCList() async {
    return _queryAdapter.queryList('SELECT * FROM ASCEntity',
        mapper: (Map<String, Object?> row) =>
            ASCEntity(row['id'] as int?, row['currentSectionId'] as int));
  }

  @override
  Future<ASCEntity?> findASCById(int id) async {
    return _queryAdapter.query('SELECT * FROM ASCEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) =>
            ASCEntity(row['id'] as int?, row['currentSectionId'] as int),
        arguments: [id]);
  }

  @override
  Future<void> deleteASCById(int id) async {
    await _queryAdapter
        .queryNoReturn('DELETE FROM ASCEntity WHERE id = ?1', arguments: [id]);
  }

  @override
  Future<void> clearAllData() async {
    await _queryAdapter.queryNoReturn('DELETE FROM ASCEntity');
  }

  @override
  Future<int> insertASC(ASCEntity survey) {
    return _aSCEntityInsertionAdapter.insertAndReturnId(
        survey, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateASC(ASCEntity survey) async {
    await _aSCEntityUpdateAdapter.update(survey, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteASC(ASCEntity survey) async {
    await _aSCEntityDeletionAdapter.delete(survey);
  }
}

class _$ASCSectionADao extends ASCSectionADao {
  _$ASCSectionADao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionAEntityInsertionAdapter = InsertionAdapter(
            database,
            'asc_section_a_entity',
            (AscSectionAEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'visitDate': item.visitDate,
                  'year': item.year,
                  'longitude': item.longitude,
                  'latitude': item.latitude,
                  'semisCode': item.semisCode,
                  'clusterCode': item.clusterCode,
                  'schoolNamePrefix': item.schoolNamePrefix,
                  'yearOfEstablishment': item.yearOfEstablishment,
                  'phone': item.phone,
                  'presentAddress': item.presentAddress,
                  'district': item.district,
                  'taluka': item.taluka,
                  'uc': item.uc,
                  'region': item.region,
                  'village': item.village,
                  'deh': item.deh,
                  'tappa': item.tappa,
                  'nationalAssembly': item.nationalAssembly,
                  'provincialAssembly': item.provincialAssembly,
                  'visibleLocation': item.visibleLocation,
                  'location': item.location,
                  'schoolLocation': item.schoolLocation,
                  'level': item.level,
                  'gender': item.gender,
                  'shift': item.shift,
                  'schoolAdministration': item.schoolAdministration,
                  'schoolDetail': item.schoolDetail,
                  'isBranchSchool': item.isBranchSchool,
                  'isCampusSchool': item.isCampusSchool,
                  'isAdoptedSchool': item.isAdoptedSchool,
                  'isClusterHubSchool': item.isClusterHubSchool,
                  'adjacentSchools': item.adjacentSchools,
                  'noOfSEFSchool': item.noOfSEFSchool,
                  'noOfPrivateSchool': item.noOfPrivateSchool,
                  'schoolDuration': item.schoolDuration,
                  'majorReason': item.majorReason,
                  'semisMainCode': item.semisMainCode,
                  'noOfMergeSchool': item.noOfMergeSchool,
                  'whoIsAdopted': item.whoIsAdopted,
                  'whoIsAdoptedOtherSpecify': item.whoIsAdoptedOtherSpecify,
                  'adoptedName': item.adoptedName,
                  'adoptedPhone': item.adoptedPhone,
                  'adoptedDate': item.adoptedDate,
                  'nameOfCHT': item.nameOfCHT,
                  'chtGazzetedOfficer': item.chtGazzetedOfficer,
                  'noOfFeederSchool': item.noOfFeederSchool
                }),
        _ascSectionAEntityUpdateAdapter = UpdateAdapter(
            database,
            'asc_section_a_entity',
            ['id'],
            (AscSectionAEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'visitDate': item.visitDate,
                  'year': item.year,
                  'longitude': item.longitude,
                  'latitude': item.latitude,
                  'semisCode': item.semisCode,
                  'clusterCode': item.clusterCode,
                  'schoolNamePrefix': item.schoolNamePrefix,
                  'yearOfEstablishment': item.yearOfEstablishment,
                  'phone': item.phone,
                  'presentAddress': item.presentAddress,
                  'district': item.district,
                  'taluka': item.taluka,
                  'uc': item.uc,
                  'region': item.region,
                  'village': item.village,
                  'deh': item.deh,
                  'tappa': item.tappa,
                  'nationalAssembly': item.nationalAssembly,
                  'provincialAssembly': item.provincialAssembly,
                  'visibleLocation': item.visibleLocation,
                  'location': item.location,
                  'schoolLocation': item.schoolLocation,
                  'level': item.level,
                  'gender': item.gender,
                  'shift': item.shift,
                  'schoolAdministration': item.schoolAdministration,
                  'schoolDetail': item.schoolDetail,
                  'isBranchSchool': item.isBranchSchool,
                  'isCampusSchool': item.isCampusSchool,
                  'isAdoptedSchool': item.isAdoptedSchool,
                  'isClusterHubSchool': item.isClusterHubSchool,
                  'adjacentSchools': item.adjacentSchools,
                  'noOfSEFSchool': item.noOfSEFSchool,
                  'noOfPrivateSchool': item.noOfPrivateSchool,
                  'schoolDuration': item.schoolDuration,
                  'majorReason': item.majorReason,
                  'semisMainCode': item.semisMainCode,
                  'noOfMergeSchool': item.noOfMergeSchool,
                  'whoIsAdopted': item.whoIsAdopted,
                  'whoIsAdoptedOtherSpecify': item.whoIsAdoptedOtherSpecify,
                  'adoptedName': item.adoptedName,
                  'adoptedPhone': item.adoptedPhone,
                  'adoptedDate': item.adoptedDate,
                  'nameOfCHT': item.nameOfCHT,
                  'chtGazzetedOfficer': item.chtGazzetedOfficer,
                  'noOfFeederSchool': item.noOfFeederSchool
                }),
        _ascSectionAEntityDeletionAdapter = DeletionAdapter(
            database,
            'asc_section_a_entity',
            ['id'],
            (AscSectionAEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'visitDate': item.visitDate,
                  'year': item.year,
                  'longitude': item.longitude,
                  'latitude': item.latitude,
                  'semisCode': item.semisCode,
                  'clusterCode': item.clusterCode,
                  'schoolNamePrefix': item.schoolNamePrefix,
                  'yearOfEstablishment': item.yearOfEstablishment,
                  'phone': item.phone,
                  'presentAddress': item.presentAddress,
                  'district': item.district,
                  'taluka': item.taluka,
                  'uc': item.uc,
                  'region': item.region,
                  'village': item.village,
                  'deh': item.deh,
                  'tappa': item.tappa,
                  'nationalAssembly': item.nationalAssembly,
                  'provincialAssembly': item.provincialAssembly,
                  'visibleLocation': item.visibleLocation,
                  'location': item.location,
                  'schoolLocation': item.schoolLocation,
                  'level': item.level,
                  'gender': item.gender,
                  'shift': item.shift,
                  'schoolAdministration': item.schoolAdministration,
                  'schoolDetail': item.schoolDetail,
                  'isBranchSchool': item.isBranchSchool,
                  'isCampusSchool': item.isCampusSchool,
                  'isAdoptedSchool': item.isAdoptedSchool,
                  'isClusterHubSchool': item.isClusterHubSchool,
                  'adjacentSchools': item.adjacentSchools,
                  'noOfSEFSchool': item.noOfSEFSchool,
                  'noOfPrivateSchool': item.noOfPrivateSchool,
                  'schoolDuration': item.schoolDuration,
                  'majorReason': item.majorReason,
                  'semisMainCode': item.semisMainCode,
                  'noOfMergeSchool': item.noOfMergeSchool,
                  'whoIsAdopted': item.whoIsAdopted,
                  'whoIsAdoptedOtherSpecify': item.whoIsAdoptedOtherSpecify,
                  'adoptedName': item.adoptedName,
                  'adoptedPhone': item.adoptedPhone,
                  'adoptedDate': item.adoptedDate,
                  'nameOfCHT': item.nameOfCHT,
                  'chtGazzetedOfficer': item.chtGazzetedOfficer,
                  'noOfFeederSchool': item.noOfFeederSchool
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionAEntity> _ascSectionAEntityInsertionAdapter;

  final UpdateAdapter<AscSectionAEntity> _ascSectionAEntityUpdateAdapter;

  final DeletionAdapter<AscSectionAEntity> _ascSectionAEntityDeletionAdapter;

  @override
  Future<List<AscSectionAEntity>> findAllASCSectionAList() async {
    return _queryAdapter.queryList('SELECT * FROM asc_section_a_entity',
        mapper: (Map<String, Object?> row) => AscSectionAEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            visitDate: row['visitDate'] as String,
            year: row['year'] as String,
            longitude: row['longitude'] as String,
            latitude: row['latitude'] as String,
            semisCode: row['semisCode'] as String,
            clusterCode: row['clusterCode'] as String,
            schoolNamePrefix: row['schoolNamePrefix'] as String,
            yearOfEstablishment: row['yearOfEstablishment'] as String,
            phone: row['phone'] as String,
            presentAddress: row['presentAddress'] as String,
            village: row['village'] as String,
            district: row['district'] as String,
            taluka: row['taluka'] as String,
            uc: row['uc'] as String,
            region: row['region'] as String,
            deh: row['deh'] as String,
            tappa: row['tappa'] as String,
            nationalAssembly: row['nationalAssembly'] as String,
            provincialAssembly: row['provincialAssembly'] as String,
            visibleLocation: row['visibleLocation'] as String,
            location: row['location'] as String,
            schoolLocation: row['schoolLocation'] as String,
            level: row['level'] as String,
            gender: row['gender'] as String,
            shift: row['shift'] as String,
            schoolAdministration: row['schoolAdministration'] as String,
            schoolDetail: row['schoolDetail'] as String,
            isBranchSchool: row['isBranchSchool'] as String,
            isCampusSchool: row['isCampusSchool'] as String,
            isAdoptedSchool: row['isAdoptedSchool'] as String,
            isClusterHubSchool: row['isClusterHubSchool'] as String,
            adjacentSchools: row['adjacentSchools'] as String,
            noOfSEFSchool: row['noOfSEFSchool'] as String,
            noOfPrivateSchool: row['noOfPrivateSchool'] as String,
            schoolDuration: row['schoolDuration'] as String,
            majorReason: row['majorReason'] as String,
            semisMainCode: row['semisMainCode'] as String,
            noOfMergeSchool: row['noOfMergeSchool'] as String,
            whoIsAdopted: row['whoIsAdopted'] as String,
            whoIsAdoptedOtherSpecify: row['whoIsAdoptedOtherSpecify'] as String,
            adoptedName: row['adoptedName'] as String,
            adoptedPhone: row['adoptedPhone'] as String,
            adoptedDate: row['adoptedDate'] as String,
            nameOfCHT: row['nameOfCHT'] as String,
            chtGazzetedOfficer: row['chtGazzetedOfficer'] as String,
            noOfFeederSchool: row['noOfFeederSchool'] as String));
  }

  @override
  Future<AscSectionAEntity?> findASCSectionAById(int id) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_a_entity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionAEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            visitDate: row['visitDate'] as String,
            year: row['year'] as String,
            longitude: row['longitude'] as String,
            latitude: row['latitude'] as String,
            semisCode: row['semisCode'] as String,
            clusterCode: row['clusterCode'] as String,
            schoolNamePrefix: row['schoolNamePrefix'] as String,
            yearOfEstablishment: row['yearOfEstablishment'] as String,
            phone: row['phone'] as String,
            presentAddress: row['presentAddress'] as String,
            village: row['village'] as String,
            district: row['district'] as String,
            taluka: row['taluka'] as String,
            uc: row['uc'] as String,
            region: row['region'] as String,
            deh: row['deh'] as String,
            tappa: row['tappa'] as String,
            nationalAssembly: row['nationalAssembly'] as String,
            provincialAssembly: row['provincialAssembly'] as String,
            visibleLocation: row['visibleLocation'] as String,
            location: row['location'] as String,
            schoolLocation: row['schoolLocation'] as String,
            level: row['level'] as String,
            gender: row['gender'] as String,
            shift: row['shift'] as String,
            schoolAdministration: row['schoolAdministration'] as String,
            schoolDetail: row['schoolDetail'] as String,
            isBranchSchool: row['isBranchSchool'] as String,
            isCampusSchool: row['isCampusSchool'] as String,
            isAdoptedSchool: row['isAdoptedSchool'] as String,
            isClusterHubSchool: row['isClusterHubSchool'] as String,
            adjacentSchools: row['adjacentSchools'] as String,
            noOfSEFSchool: row['noOfSEFSchool'] as String,
            noOfPrivateSchool: row['noOfPrivateSchool'] as String,
            schoolDuration: row['schoolDuration'] as String,
            majorReason: row['majorReason'] as String,
            semisMainCode: row['semisMainCode'] as String,
            noOfMergeSchool: row['noOfMergeSchool'] as String,
            whoIsAdopted: row['whoIsAdopted'] as String,
            whoIsAdoptedOtherSpecify: row['whoIsAdoptedOtherSpecify'] as String,
            adoptedName: row['adoptedName'] as String,
            adoptedPhone: row['adoptedPhone'] as String,
            adoptedDate: row['adoptedDate'] as String,
            nameOfCHT: row['nameOfCHT'] as String,
            chtGazzetedOfficer: row['chtGazzetedOfficer'] as String,
            noOfFeederSchool: row['noOfFeederSchool'] as String),
        arguments: [id]);
  }

  @override
  Future<AscSectionAEntity?> findASCSectionAByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_a_entity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionAEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            visitDate: row['visitDate'] as String,
            year: row['year'] as String,
            longitude: row['longitude'] as String,
            latitude: row['latitude'] as String,
            semisCode: row['semisCode'] as String,
            clusterCode: row['clusterCode'] as String,
            schoolNamePrefix: row['schoolNamePrefix'] as String,
            yearOfEstablishment: row['yearOfEstablishment'] as String,
            phone: row['phone'] as String,
            presentAddress: row['presentAddress'] as String,
            village: row['village'] as String,
            district: row['district'] as String,
            taluka: row['taluka'] as String,
            uc: row['uc'] as String,
            region: row['region'] as String,
            deh: row['deh'] as String,
            tappa: row['tappa'] as String,
            nationalAssembly: row['nationalAssembly'] as String,
            provincialAssembly: row['provincialAssembly'] as String,
            visibleLocation: row['visibleLocation'] as String,
            location: row['location'] as String,
            schoolLocation: row['schoolLocation'] as String,
            level: row['level'] as String,
            gender: row['gender'] as String,
            shift: row['shift'] as String,
            schoolAdministration: row['schoolAdministration'] as String,
            schoolDetail: row['schoolDetail'] as String,
            isBranchSchool: row['isBranchSchool'] as String,
            isCampusSchool: row['isCampusSchool'] as String,
            isAdoptedSchool: row['isAdoptedSchool'] as String,
            isClusterHubSchool: row['isClusterHubSchool'] as String,
            adjacentSchools: row['adjacentSchools'] as String,
            noOfSEFSchool: row['noOfSEFSchool'] as String,
            noOfPrivateSchool: row['noOfPrivateSchool'] as String,
            schoolDuration: row['schoolDuration'] as String,
            majorReason: row['majorReason'] as String,
            semisMainCode: row['semisMainCode'] as String,
            noOfMergeSchool: row['noOfMergeSchool'] as String,
            whoIsAdopted: row['whoIsAdopted'] as String,
            whoIsAdoptedOtherSpecify: row['whoIsAdoptedOtherSpecify'] as String,
            adoptedName: row['adoptedName'] as String,
            adoptedPhone: row['adoptedPhone'] as String,
            adoptedDate: row['adoptedDate'] as String,
            nameOfCHT: row['nameOfCHT'] as String,
            chtGazzetedOfficer: row['chtGazzetedOfficer'] as String,
            noOfFeederSchool: row['noOfFeederSchool'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteASCSectionAById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM asc_section_a_entity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<int> insertASCSectionA(AscSectionAEntity aSCSectionA) {
    return _ascSectionAEntityInsertionAdapter.insertAndReturnId(
        aSCSectionA, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateASCSectionA(AscSectionAEntity aSCSectionA) async {
    await _ascSectionAEntityUpdateAdapter.update(
        aSCSectionA, OnConflictStrategy.replace);
  }

  @override
  Future<void> deleteASCSectionA(AscSectionAEntity aSCSectionA) async {
    await _ascSectionAEntityDeletionAdapter.delete(aSCSectionA);
  }
}

class _$AscSectionBDao extends AscSectionBDao {
  _$AscSectionBDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionBEntityInsertionAdapter = InsertionAdapter(
            database,
            'asc_section_b_entity',
            (AscSectionBEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'totalArea': item.totalArea,
                  'totalRooms': item.totalRooms,
                  'totalClassRooms': item.totalClassRooms,
                  'primary': item.primary,
                  'postPrimary': item.postPrimary,
                  'sharedBuildingSemisId': item.sharedBuildingSemisId,
                  'buildingAvailability': item.buildingAvailability,
                  'buildingOwnership': item.buildingOwnership,
                  'buildingOwnershipOtherSpecify':
                      item.buildingOwnershipOtherSpecify,
                  'isSchoolSecurityType': item.isSchoolSecurityType,
                  'typeOfBuilding': item.typeOfBuilding,
                  'buildingCondition': item.buildingCondition,
                  'isSchoolMainGate': item.isSchoolMainGate,
                  'ifHasSecurity': item.ifHasSecurity,
                  'ifHasSecurityOtherSpecify': item.ifHasSecurityOtherSpecify,
                  'hasRoomFacilities': item.hasRoomFacilities
                }),
        _ascSectionBEntityUpdateAdapter = UpdateAdapter(
            database,
            'asc_section_b_entity',
            ['id'],
            (AscSectionBEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'totalArea': item.totalArea,
                  'totalRooms': item.totalRooms,
                  'totalClassRooms': item.totalClassRooms,
                  'primary': item.primary,
                  'postPrimary': item.postPrimary,
                  'sharedBuildingSemisId': item.sharedBuildingSemisId,
                  'buildingAvailability': item.buildingAvailability,
                  'buildingOwnership': item.buildingOwnership,
                  'buildingOwnershipOtherSpecify':
                      item.buildingOwnershipOtherSpecify,
                  'isSchoolSecurityType': item.isSchoolSecurityType,
                  'typeOfBuilding': item.typeOfBuilding,
                  'buildingCondition': item.buildingCondition,
                  'isSchoolMainGate': item.isSchoolMainGate,
                  'ifHasSecurity': item.ifHasSecurity,
                  'ifHasSecurityOtherSpecify': item.ifHasSecurityOtherSpecify,
                  'hasRoomFacilities': item.hasRoomFacilities
                }),
        _ascSectionBEntityDeletionAdapter = DeletionAdapter(
            database,
            'asc_section_b_entity',
            ['id'],
            (AscSectionBEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'totalArea': item.totalArea,
                  'totalRooms': item.totalRooms,
                  'totalClassRooms': item.totalClassRooms,
                  'primary': item.primary,
                  'postPrimary': item.postPrimary,
                  'sharedBuildingSemisId': item.sharedBuildingSemisId,
                  'buildingAvailability': item.buildingAvailability,
                  'buildingOwnership': item.buildingOwnership,
                  'buildingOwnershipOtherSpecify':
                      item.buildingOwnershipOtherSpecify,
                  'isSchoolSecurityType': item.isSchoolSecurityType,
                  'typeOfBuilding': item.typeOfBuilding,
                  'buildingCondition': item.buildingCondition,
                  'isSchoolMainGate': item.isSchoolMainGate,
                  'ifHasSecurity': item.ifHasSecurity,
                  'ifHasSecurityOtherSpecify': item.ifHasSecurityOtherSpecify,
                  'hasRoomFacilities': item.hasRoomFacilities
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionBEntity> _ascSectionBEntityInsertionAdapter;

  final UpdateAdapter<AscSectionBEntity> _ascSectionBEntityUpdateAdapter;

  final DeletionAdapter<AscSectionBEntity> _ascSectionBEntityDeletionAdapter;

  @override
  Future<List<AscSectionBEntity>> findAllAscSectionBList() async {
    return _queryAdapter.queryList('SELECT * FROM asc_section_b_entity',
        mapper: (Map<String, Object?> row) => AscSectionBEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            totalArea: row['totalArea'] as String,
            totalRooms: row['totalRooms'] as String,
            totalClassRooms: row['totalClassRooms'] as String,
            primary: row['primary'] as String,
            postPrimary: row['postPrimary'] as String,
            sharedBuildingSemisId: row['sharedBuildingSemisId'] as String,
            buildingAvailability: row['buildingAvailability'] as String,
            buildingOwnership: row['buildingOwnership'] as String,
            buildingOwnershipOtherSpecify:
                row['buildingOwnershipOtherSpecify'] as String,
            isSchoolSecurityType: row['isSchoolSecurityType'] as String,
            typeOfBuilding: row['typeOfBuilding'] as String,
            buildingCondition: row['buildingCondition'] as String,
            isSchoolMainGate: row['isSchoolMainGate'] as String,
            ifHasSecurity: row['ifHasSecurity'] as String,
            ifHasSecurityOtherSpecify:
                row['ifHasSecurityOtherSpecify'] as String,
            hasRoomFacilities: row['hasRoomFacilities'] as String));
  }

  @override
  Future<AscSectionBEntity?> findAscSectionBById(int id) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_b_entity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionBEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            totalArea: row['totalArea'] as String,
            totalRooms: row['totalRooms'] as String,
            totalClassRooms: row['totalClassRooms'] as String,
            primary: row['primary'] as String,
            postPrimary: row['postPrimary'] as String,
            sharedBuildingSemisId: row['sharedBuildingSemisId'] as String,
            buildingAvailability: row['buildingAvailability'] as String,
            buildingOwnership: row['buildingOwnership'] as String,
            buildingOwnershipOtherSpecify:
                row['buildingOwnershipOtherSpecify'] as String,
            isSchoolSecurityType: row['isSchoolSecurityType'] as String,
            typeOfBuilding: row['typeOfBuilding'] as String,
            buildingCondition: row['buildingCondition'] as String,
            isSchoolMainGate: row['isSchoolMainGate'] as String,
            ifHasSecurity: row['ifHasSecurity'] as String,
            ifHasSecurityOtherSpecify:
                row['ifHasSecurityOtherSpecify'] as String,
            hasRoomFacilities: row['hasRoomFacilities'] as String),
        arguments: [id]);
  }

  @override
  Future<AscSectionBEntity?> findAscSectionBByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_b_entity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionBEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            totalArea: row['totalArea'] as String,
            totalRooms: row['totalRooms'] as String,
            totalClassRooms: row['totalClassRooms'] as String,
            primary: row['primary'] as String,
            postPrimary: row['postPrimary'] as String,
            sharedBuildingSemisId: row['sharedBuildingSemisId'] as String,
            buildingAvailability: row['buildingAvailability'] as String,
            buildingOwnership: row['buildingOwnership'] as String,
            buildingOwnershipOtherSpecify:
                row['buildingOwnershipOtherSpecify'] as String,
            isSchoolSecurityType: row['isSchoolSecurityType'] as String,
            typeOfBuilding: row['typeOfBuilding'] as String,
            buildingCondition: row['buildingCondition'] as String,
            isSchoolMainGate: row['isSchoolMainGate'] as String,
            ifHasSecurity: row['ifHasSecurity'] as String,
            ifHasSecurityOtherSpecify:
                row['ifHasSecurityOtherSpecify'] as String,
            hasRoomFacilities: row['hasRoomFacilities'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteAscSectionBById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM asc_section_b_entity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<int> insertAscSectionB(AscSectionBEntity ascSectionB) {
    return _ascSectionBEntityInsertionAdapter.insertAndReturnId(
        ascSectionB, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateAscSectionB(AscSectionBEntity ascSectionB) async {
    await _ascSectionBEntityUpdateAdapter.update(
        ascSectionB, OnConflictStrategy.replace);
  }

  @override
  Future<void> deleteAscSectionB(AscSectionBEntity ascSectionB) async {
    await _ascSectionBEntityDeletionAdapter.delete(ascSectionB);
  }
}

class _$AscSectionCDao extends AscSectionCDao {
  _$AscSectionCDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionCEntityInsertionAdapter = InsertionAdapter(
            database,
            'SectionCEntity',
            (AscSectionCEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'electricityAvailable': item.electricityAvailable,
                  'reasonForNoElectricity': item.reasonForNoElectricity,
                  'statusOfElectrification': item.statusOfElectrification,
                  'electricitySource': item.electricitySource,
                  'meterDetails': item.meterDetails,
                  'noOfSolarPlates': item.noOfSolarPlates,
                  'boundaryWallAvailable': item.boundaryWallAvailable,
                  'heightOfBoundaryWall': item.heightOfBoundaryWall,
                  'conditionOfBoundaryWall': item.conditionOfBoundaryWall,
                  'waterAvailable': item.waterAvailable,
                  'studentToiletFacility': item.studentToiletFacility,
                  'staffToiletFacility': item.staffToiletFacility,
                  'functionalToiletConditions': item.functionalToiletConditions,
                  'nonFunctionalToiletReasons': item.nonFunctionalToiletReasons,
                  'rampAvailable': item.rampAvailable,
                  'handWashFacility': item.handWashFacility,
                  'drinkingWaterSource': item.drinkingWaterSource,
                  'drinkingWaterProvisionMode': item.drinkingWaterProvisionMode,
                  'toiletLockSystemAvailable': item.toiletLockSystemAvailable,
                  'specialNeedsToiletAvailable':
                      item.specialNeedsToiletAvailable,
                  'studentsCanLockToilet': item.studentsCanLockToilet,
                  'soapAvailableAtHandWash': item.soapAvailableAtHandWash,
                  'functionalStudentToilets': item.functionalStudentToilets,
                  'nonFunctionalStudentToilets':
                      item.nonFunctionalStudentToilets,
                  'functionalStaffToilets': item.functionalStaffToilets,
                  'nonFunctionalStaffToilets': item.nonFunctionalStaffToilets,
                  'firstAidItemsAvailable': item.firstAidItemsAvailable,
                  'libraryBooksCount': item.libraryBooksCount,
                  'sportsEquipmentAvailable': item.sportsEquipmentAvailable,
                  'treePlantationCount': item.treePlantationCount,
                  'internetConnectionType': item.internetConnectionType,
                  'internetSignalCoverage': item.internetSignalCoverage,
                  'playGroundArea': item.playGroundArea,
                  'computerLabAvailable': item.computerLabAvailable,
                  'computerLabAttendantAvailable':
                      item.computerLabAttendantAvailable,
                  'chemistryLabAvailable': item.chemistryLabAvailable,
                  'chemistryLabAttendantAvailable':
                      item.chemistryLabAttendantAvailable,
                  'biologyLabAvailable': item.biologyLabAvailable,
                  'biologyLabAttendantAvailable':
                      item.biologyLabAttendantAvailable,
                  'scienceLabAvailable': item.scienceLabAvailable,
                  'scienceLabAttendantAvailable':
                      item.scienceLabAttendantAvailable,
                  'physicsLabAvailable': item.physicsLabAvailable,
                  'physicsLabAttendantAvailable':
                      item.physicsLabAttendantAvailable,
                  'homeEconomicsLabAvailable': item.homeEconomicsLabAvailable,
                  'homeEconomicsLabAttendantAvailable':
                      item.homeEconomicsLabAttendantAvailable,
                  'ictFacilityAvailable': item.ictFacilityAvailable,
                  'digitalFacilityForOnlineTeaching':
                      item.digitalFacilityForOnlineTeaching,
                  'medicalFirstAidBox': item.medicalFirstAidBox,
                  'playGround': item.playGround,
                  'library': item.library,
                  'sportsEquipment': item.sportsEquipment,
                  'treePlantation': item.treePlantation,
                  'internetConnection': item.internetConnection,
                  'mobileServiceAvailable': item.mobileServiceAvailable,
                  'hostel': item.hostel,
                  'canteen': item.canteen,
                  'auditorium': item.auditorium,
                  'noOfHostelRooms': item.noOfHostelRooms,
                  'canteenAdministratedBy': item.canteenAdministratedBy,
                  'auditoriumScreenSoundSystem':
                      item.auditoriumScreenSoundSystem,
                  'blackboardsWorking': item.blackboardsWorking,
                  'whiteBoardsWorking': item.whiteBoardsWorking,
                  'smartBoardWorking': item.smartBoardWorking,
                  'noticeBoardWorking': item.noticeBoardWorking,
                  'studentChairsSingleDeskWorking':
                      item.studentChairsSingleDeskWorking,
                  'twoSeaterStudentDeskWorking':
                      item.twoSeaterStudentDeskWorking,
                  'threeSeaterStudentDeskWorking':
                      item.threeSeaterStudentDeskWorking,
                  'studentBenchesWorking': item.studentBenchesWorking,
                  'teacherChairsWorking': item.teacherChairsWorking,
                  'teacherTablesWorking': item.teacherTablesWorking,
                  'almirahsWorking': item.almirahsWorking,
                  'computersForLabWorking': item.computersForLabWorking,
                  'computersForOfficeWorking': item.computersForOfficeWorking,
                  'tabletSmartPhoneWorking': item.tabletSmartPhoneWorking,
                  'laptopChromebookWorking': item.laptopChromebookWorking,
                  'fireExtinguisherWorking': item.fireExtinguisherWorking,
                  'scannerWorking': item.scannerWorking,
                  'printerWorking': item.printerWorking,
                  'multiMediaProjectorWorking': item.multiMediaProjectorWorking,
                  'ledTvForStudentWorking': item.ledTvForStudentWorking,
                  'blackboardsRepairable': item.blackboardsRepairable,
                  'whiteBoardsRepairable': item.whiteBoardsRepairable,
                  'smartBoardRepairable': item.smartBoardRepairable,
                  'noticeBoardRepairable': item.noticeBoardRepairable,
                  'studentChairsSingleDeskRepairable':
                      item.studentChairsSingleDeskRepairable,
                  'twoSeaterStudentDeskRepairable':
                      item.twoSeaterStudentDeskRepairable,
                  'threeSeaterStudentDeskRepairable':
                      item.threeSeaterStudentDeskRepairable,
                  'studentBenchesRepairable': item.studentBenchesRepairable,
                  'teacherChairsRepairable': item.teacherChairsRepairable,
                  'teacherTablesRepairable': item.teacherTablesRepairable,
                  'almirahsRepairable': item.almirahsRepairable,
                  'computersForLabRepairable': item.computersForLabRepairable,
                  'computersForOfficeRepairable':
                      item.computersForOfficeRepairable,
                  'tabletSmartPhoneRepairable': item.tabletSmartPhoneRepairable,
                  'laptopChromebookRepairable': item.laptopChromebookRepairable,
                  'fireExtinguisherRepairable': item.fireExtinguisherRepairable,
                  'scannerRepairable': item.scannerRepairable,
                  'printerRepairable': item.printerRepairable,
                  'multiMediaProjectorRepairable':
                      item.multiMediaProjectorRepairable,
                  'ledTvForStudentRepairable': item.ledTvForStudentRepairable,
                  'blackboardsTotal': item.blackboardsTotal,
                  'whiteBoardsTotal': item.whiteBoardsTotal,
                  'smartBoardTotal': item.smartBoardTotal,
                  'noticeBoardTotal': item.noticeBoardTotal,
                  'studentChairsSingleDeskTotal':
                      item.studentChairsSingleDeskTotal,
                  'twoSeaterStudentDeskTotal': item.twoSeaterStudentDeskTotal,
                  'threeSeaterStudentDeskTotal':
                      item.threeSeaterStudentDeskTotal,
                  'studentBenchesTotal': item.studentBenchesTotal,
                  'teacherChairsTotal': item.teacherChairsTotal,
                  'teacherTablesTotal': item.teacherTablesTotal,
                  'almirahsTotal': item.almirahsTotal,
                  'computersForLabTotal': item.computersForLabTotal,
                  'computersForOfficeTotal': item.computersForOfficeTotal,
                  'tabletSmartPhoneTotal': item.tabletSmartPhoneTotal,
                  'laptopChromebookTotal': item.laptopChromebookTotal,
                  'fireExtinguisherTotal': item.fireExtinguisherTotal,
                  'scannerTotal': item.scannerTotal,
                  'printerTotal': item.printerTotal,
                  'multiMediaProjectorTotal': item.multiMediaProjectorTotal,
                  'ledTvForStudentTotal': item.ledTvForStudentTotal
                }),
        _ascSectionCEntityUpdateAdapter = UpdateAdapter(
            database,
            'SectionCEntity',
            ['id'],
            (AscSectionCEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'electricityAvailable': item.electricityAvailable,
                  'reasonForNoElectricity': item.reasonForNoElectricity,
                  'statusOfElectrification': item.statusOfElectrification,
                  'electricitySource': item.electricitySource,
                  'meterDetails': item.meterDetails,
                  'noOfSolarPlates': item.noOfSolarPlates,
                  'boundaryWallAvailable': item.boundaryWallAvailable,
                  'heightOfBoundaryWall': item.heightOfBoundaryWall,
                  'conditionOfBoundaryWall': item.conditionOfBoundaryWall,
                  'waterAvailable': item.waterAvailable,
                  'studentToiletFacility': item.studentToiletFacility,
                  'staffToiletFacility': item.staffToiletFacility,
                  'functionalToiletConditions': item.functionalToiletConditions,
                  'nonFunctionalToiletReasons': item.nonFunctionalToiletReasons,
                  'rampAvailable': item.rampAvailable,
                  'handWashFacility': item.handWashFacility,
                  'drinkingWaterSource': item.drinkingWaterSource,
                  'drinkingWaterProvisionMode': item.drinkingWaterProvisionMode,
                  'toiletLockSystemAvailable': item.toiletLockSystemAvailable,
                  'specialNeedsToiletAvailable':
                      item.specialNeedsToiletAvailable,
                  'studentsCanLockToilet': item.studentsCanLockToilet,
                  'soapAvailableAtHandWash': item.soapAvailableAtHandWash,
                  'functionalStudentToilets': item.functionalStudentToilets,
                  'nonFunctionalStudentToilets':
                      item.nonFunctionalStudentToilets,
                  'functionalStaffToilets': item.functionalStaffToilets,
                  'nonFunctionalStaffToilets': item.nonFunctionalStaffToilets,
                  'firstAidItemsAvailable': item.firstAidItemsAvailable,
                  'libraryBooksCount': item.libraryBooksCount,
                  'sportsEquipmentAvailable': item.sportsEquipmentAvailable,
                  'treePlantationCount': item.treePlantationCount,
                  'internetConnectionType': item.internetConnectionType,
                  'internetSignalCoverage': item.internetSignalCoverage,
                  'playGroundArea': item.playGroundArea,
                  'computerLabAvailable': item.computerLabAvailable,
                  'computerLabAttendantAvailable':
                      item.computerLabAttendantAvailable,
                  'chemistryLabAvailable': item.chemistryLabAvailable,
                  'chemistryLabAttendantAvailable':
                      item.chemistryLabAttendantAvailable,
                  'biologyLabAvailable': item.biologyLabAvailable,
                  'biologyLabAttendantAvailable':
                      item.biologyLabAttendantAvailable,
                  'scienceLabAvailable': item.scienceLabAvailable,
                  'scienceLabAttendantAvailable':
                      item.scienceLabAttendantAvailable,
                  'physicsLabAvailable': item.physicsLabAvailable,
                  'physicsLabAttendantAvailable':
                      item.physicsLabAttendantAvailable,
                  'homeEconomicsLabAvailable': item.homeEconomicsLabAvailable,
                  'homeEconomicsLabAttendantAvailable':
                      item.homeEconomicsLabAttendantAvailable,
                  'ictFacilityAvailable': item.ictFacilityAvailable,
                  'digitalFacilityForOnlineTeaching':
                      item.digitalFacilityForOnlineTeaching,
                  'medicalFirstAidBox': item.medicalFirstAidBox,
                  'playGround': item.playGround,
                  'library': item.library,
                  'sportsEquipment': item.sportsEquipment,
                  'treePlantation': item.treePlantation,
                  'internetConnection': item.internetConnection,
                  'mobileServiceAvailable': item.mobileServiceAvailable,
                  'hostel': item.hostel,
                  'canteen': item.canteen,
                  'auditorium': item.auditorium,
                  'noOfHostelRooms': item.noOfHostelRooms,
                  'canteenAdministratedBy': item.canteenAdministratedBy,
                  'auditoriumScreenSoundSystem':
                      item.auditoriumScreenSoundSystem,
                  'blackboardsWorking': item.blackboardsWorking,
                  'whiteBoardsWorking': item.whiteBoardsWorking,
                  'smartBoardWorking': item.smartBoardWorking,
                  'noticeBoardWorking': item.noticeBoardWorking,
                  'studentChairsSingleDeskWorking':
                      item.studentChairsSingleDeskWorking,
                  'twoSeaterStudentDeskWorking':
                      item.twoSeaterStudentDeskWorking,
                  'threeSeaterStudentDeskWorking':
                      item.threeSeaterStudentDeskWorking,
                  'studentBenchesWorking': item.studentBenchesWorking,
                  'teacherChairsWorking': item.teacherChairsWorking,
                  'teacherTablesWorking': item.teacherTablesWorking,
                  'almirahsWorking': item.almirahsWorking,
                  'computersForLabWorking': item.computersForLabWorking,
                  'computersForOfficeWorking': item.computersForOfficeWorking,
                  'tabletSmartPhoneWorking': item.tabletSmartPhoneWorking,
                  'laptopChromebookWorking': item.laptopChromebookWorking,
                  'fireExtinguisherWorking': item.fireExtinguisherWorking,
                  'scannerWorking': item.scannerWorking,
                  'printerWorking': item.printerWorking,
                  'multiMediaProjectorWorking': item.multiMediaProjectorWorking,
                  'ledTvForStudentWorking': item.ledTvForStudentWorking,
                  'blackboardsRepairable': item.blackboardsRepairable,
                  'whiteBoardsRepairable': item.whiteBoardsRepairable,
                  'smartBoardRepairable': item.smartBoardRepairable,
                  'noticeBoardRepairable': item.noticeBoardRepairable,
                  'studentChairsSingleDeskRepairable':
                      item.studentChairsSingleDeskRepairable,
                  'twoSeaterStudentDeskRepairable':
                      item.twoSeaterStudentDeskRepairable,
                  'threeSeaterStudentDeskRepairable':
                      item.threeSeaterStudentDeskRepairable,
                  'studentBenchesRepairable': item.studentBenchesRepairable,
                  'teacherChairsRepairable': item.teacherChairsRepairable,
                  'teacherTablesRepairable': item.teacherTablesRepairable,
                  'almirahsRepairable': item.almirahsRepairable,
                  'computersForLabRepairable': item.computersForLabRepairable,
                  'computersForOfficeRepairable':
                      item.computersForOfficeRepairable,
                  'tabletSmartPhoneRepairable': item.tabletSmartPhoneRepairable,
                  'laptopChromebookRepairable': item.laptopChromebookRepairable,
                  'fireExtinguisherRepairable': item.fireExtinguisherRepairable,
                  'scannerRepairable': item.scannerRepairable,
                  'printerRepairable': item.printerRepairable,
                  'multiMediaProjectorRepairable':
                      item.multiMediaProjectorRepairable,
                  'ledTvForStudentRepairable': item.ledTvForStudentRepairable,
                  'blackboardsTotal': item.blackboardsTotal,
                  'whiteBoardsTotal': item.whiteBoardsTotal,
                  'smartBoardTotal': item.smartBoardTotal,
                  'noticeBoardTotal': item.noticeBoardTotal,
                  'studentChairsSingleDeskTotal':
                      item.studentChairsSingleDeskTotal,
                  'twoSeaterStudentDeskTotal': item.twoSeaterStudentDeskTotal,
                  'threeSeaterStudentDeskTotal':
                      item.threeSeaterStudentDeskTotal,
                  'studentBenchesTotal': item.studentBenchesTotal,
                  'teacherChairsTotal': item.teacherChairsTotal,
                  'teacherTablesTotal': item.teacherTablesTotal,
                  'almirahsTotal': item.almirahsTotal,
                  'computersForLabTotal': item.computersForLabTotal,
                  'computersForOfficeTotal': item.computersForOfficeTotal,
                  'tabletSmartPhoneTotal': item.tabletSmartPhoneTotal,
                  'laptopChromebookTotal': item.laptopChromebookTotal,
                  'fireExtinguisherTotal': item.fireExtinguisherTotal,
                  'scannerTotal': item.scannerTotal,
                  'printerTotal': item.printerTotal,
                  'multiMediaProjectorTotal': item.multiMediaProjectorTotal,
                  'ledTvForStudentTotal': item.ledTvForStudentTotal
                }),
        _ascSectionCEntityDeletionAdapter = DeletionAdapter(
            database,
            'SectionCEntity',
            ['id'],
            (AscSectionCEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'electricityAvailable': item.electricityAvailable,
                  'reasonForNoElectricity': item.reasonForNoElectricity,
                  'statusOfElectrification': item.statusOfElectrification,
                  'electricitySource': item.electricitySource,
                  'meterDetails': item.meterDetails,
                  'noOfSolarPlates': item.noOfSolarPlates,
                  'boundaryWallAvailable': item.boundaryWallAvailable,
                  'heightOfBoundaryWall': item.heightOfBoundaryWall,
                  'conditionOfBoundaryWall': item.conditionOfBoundaryWall,
                  'waterAvailable': item.waterAvailable,
                  'studentToiletFacility': item.studentToiletFacility,
                  'staffToiletFacility': item.staffToiletFacility,
                  'functionalToiletConditions': item.functionalToiletConditions,
                  'nonFunctionalToiletReasons': item.nonFunctionalToiletReasons,
                  'rampAvailable': item.rampAvailable,
                  'handWashFacility': item.handWashFacility,
                  'drinkingWaterSource': item.drinkingWaterSource,
                  'drinkingWaterProvisionMode': item.drinkingWaterProvisionMode,
                  'toiletLockSystemAvailable': item.toiletLockSystemAvailable,
                  'specialNeedsToiletAvailable':
                      item.specialNeedsToiletAvailable,
                  'studentsCanLockToilet': item.studentsCanLockToilet,
                  'soapAvailableAtHandWash': item.soapAvailableAtHandWash,
                  'functionalStudentToilets': item.functionalStudentToilets,
                  'nonFunctionalStudentToilets':
                      item.nonFunctionalStudentToilets,
                  'functionalStaffToilets': item.functionalStaffToilets,
                  'nonFunctionalStaffToilets': item.nonFunctionalStaffToilets,
                  'firstAidItemsAvailable': item.firstAidItemsAvailable,
                  'libraryBooksCount': item.libraryBooksCount,
                  'sportsEquipmentAvailable': item.sportsEquipmentAvailable,
                  'treePlantationCount': item.treePlantationCount,
                  'internetConnectionType': item.internetConnectionType,
                  'internetSignalCoverage': item.internetSignalCoverage,
                  'playGroundArea': item.playGroundArea,
                  'computerLabAvailable': item.computerLabAvailable,
                  'computerLabAttendantAvailable':
                      item.computerLabAttendantAvailable,
                  'chemistryLabAvailable': item.chemistryLabAvailable,
                  'chemistryLabAttendantAvailable':
                      item.chemistryLabAttendantAvailable,
                  'biologyLabAvailable': item.biologyLabAvailable,
                  'biologyLabAttendantAvailable':
                      item.biologyLabAttendantAvailable,
                  'scienceLabAvailable': item.scienceLabAvailable,
                  'scienceLabAttendantAvailable':
                      item.scienceLabAttendantAvailable,
                  'physicsLabAvailable': item.physicsLabAvailable,
                  'physicsLabAttendantAvailable':
                      item.physicsLabAttendantAvailable,
                  'homeEconomicsLabAvailable': item.homeEconomicsLabAvailable,
                  'homeEconomicsLabAttendantAvailable':
                      item.homeEconomicsLabAttendantAvailable,
                  'ictFacilityAvailable': item.ictFacilityAvailable,
                  'digitalFacilityForOnlineTeaching':
                      item.digitalFacilityForOnlineTeaching,
                  'medicalFirstAidBox': item.medicalFirstAidBox,
                  'playGround': item.playGround,
                  'library': item.library,
                  'sportsEquipment': item.sportsEquipment,
                  'treePlantation': item.treePlantation,
                  'internetConnection': item.internetConnection,
                  'mobileServiceAvailable': item.mobileServiceAvailable,
                  'hostel': item.hostel,
                  'canteen': item.canteen,
                  'auditorium': item.auditorium,
                  'noOfHostelRooms': item.noOfHostelRooms,
                  'canteenAdministratedBy': item.canteenAdministratedBy,
                  'auditoriumScreenSoundSystem':
                      item.auditoriumScreenSoundSystem,
                  'blackboardsWorking': item.blackboardsWorking,
                  'whiteBoardsWorking': item.whiteBoardsWorking,
                  'smartBoardWorking': item.smartBoardWorking,
                  'noticeBoardWorking': item.noticeBoardWorking,
                  'studentChairsSingleDeskWorking':
                      item.studentChairsSingleDeskWorking,
                  'twoSeaterStudentDeskWorking':
                      item.twoSeaterStudentDeskWorking,
                  'threeSeaterStudentDeskWorking':
                      item.threeSeaterStudentDeskWorking,
                  'studentBenchesWorking': item.studentBenchesWorking,
                  'teacherChairsWorking': item.teacherChairsWorking,
                  'teacherTablesWorking': item.teacherTablesWorking,
                  'almirahsWorking': item.almirahsWorking,
                  'computersForLabWorking': item.computersForLabWorking,
                  'computersForOfficeWorking': item.computersForOfficeWorking,
                  'tabletSmartPhoneWorking': item.tabletSmartPhoneWorking,
                  'laptopChromebookWorking': item.laptopChromebookWorking,
                  'fireExtinguisherWorking': item.fireExtinguisherWorking,
                  'scannerWorking': item.scannerWorking,
                  'printerWorking': item.printerWorking,
                  'multiMediaProjectorWorking': item.multiMediaProjectorWorking,
                  'ledTvForStudentWorking': item.ledTvForStudentWorking,
                  'blackboardsRepairable': item.blackboardsRepairable,
                  'whiteBoardsRepairable': item.whiteBoardsRepairable,
                  'smartBoardRepairable': item.smartBoardRepairable,
                  'noticeBoardRepairable': item.noticeBoardRepairable,
                  'studentChairsSingleDeskRepairable':
                      item.studentChairsSingleDeskRepairable,
                  'twoSeaterStudentDeskRepairable':
                      item.twoSeaterStudentDeskRepairable,
                  'threeSeaterStudentDeskRepairable':
                      item.threeSeaterStudentDeskRepairable,
                  'studentBenchesRepairable': item.studentBenchesRepairable,
                  'teacherChairsRepairable': item.teacherChairsRepairable,
                  'teacherTablesRepairable': item.teacherTablesRepairable,
                  'almirahsRepairable': item.almirahsRepairable,
                  'computersForLabRepairable': item.computersForLabRepairable,
                  'computersForOfficeRepairable':
                      item.computersForOfficeRepairable,
                  'tabletSmartPhoneRepairable': item.tabletSmartPhoneRepairable,
                  'laptopChromebookRepairable': item.laptopChromebookRepairable,
                  'fireExtinguisherRepairable': item.fireExtinguisherRepairable,
                  'scannerRepairable': item.scannerRepairable,
                  'printerRepairable': item.printerRepairable,
                  'multiMediaProjectorRepairable':
                      item.multiMediaProjectorRepairable,
                  'ledTvForStudentRepairable': item.ledTvForStudentRepairable,
                  'blackboardsTotal': item.blackboardsTotal,
                  'whiteBoardsTotal': item.whiteBoardsTotal,
                  'smartBoardTotal': item.smartBoardTotal,
                  'noticeBoardTotal': item.noticeBoardTotal,
                  'studentChairsSingleDeskTotal':
                      item.studentChairsSingleDeskTotal,
                  'twoSeaterStudentDeskTotal': item.twoSeaterStudentDeskTotal,
                  'threeSeaterStudentDeskTotal':
                      item.threeSeaterStudentDeskTotal,
                  'studentBenchesTotal': item.studentBenchesTotal,
                  'teacherChairsTotal': item.teacherChairsTotal,
                  'teacherTablesTotal': item.teacherTablesTotal,
                  'almirahsTotal': item.almirahsTotal,
                  'computersForLabTotal': item.computersForLabTotal,
                  'computersForOfficeTotal': item.computersForOfficeTotal,
                  'tabletSmartPhoneTotal': item.tabletSmartPhoneTotal,
                  'laptopChromebookTotal': item.laptopChromebookTotal,
                  'fireExtinguisherTotal': item.fireExtinguisherTotal,
                  'scannerTotal': item.scannerTotal,
                  'printerTotal': item.printerTotal,
                  'multiMediaProjectorTotal': item.multiMediaProjectorTotal,
                  'ledTvForStudentTotal': item.ledTvForStudentTotal
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionCEntity> _ascSectionCEntityInsertionAdapter;

  final UpdateAdapter<AscSectionCEntity> _ascSectionCEntityUpdateAdapter;

  final DeletionAdapter<AscSectionCEntity> _ascSectionCEntityDeletionAdapter;

  @override
  Future<List<AscSectionCEntity>> findAllSectionCEntitiesList() async {
    return _queryAdapter.queryList('SELECT * FROM SectionCEntity',
        mapper: (Map<String, Object?> row) => AscSectionCEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            electricityAvailable: row['electricityAvailable'] as String,
            reasonForNoElectricity: row['reasonForNoElectricity'] as String,
            statusOfElectrification: row['statusOfElectrification'] as String,
            electricitySource: row['electricitySource'] as String,
            meterDetails: row['meterDetails'] as String,
            noOfSolarPlates: row['noOfSolarPlates'] as int,
            boundaryWallAvailable: row['boundaryWallAvailable'] as String,
            heightOfBoundaryWall: row['heightOfBoundaryWall'] as String,
            conditionOfBoundaryWall: row['conditionOfBoundaryWall'] as String,
            waterAvailable: row['waterAvailable'] as String,
            studentToiletFacility: row['studentToiletFacility'] as String,
            staffToiletFacility: row['staffToiletFacility'] as String,
            functionalToiletConditions:
                row['functionalToiletConditions'] as String,
            nonFunctionalToiletReasons:
                row['nonFunctionalToiletReasons'] as String,
            rampAvailable: row['rampAvailable'] as String,
            handWashFacility: row['handWashFacility'] as String,
            drinkingWaterSource: row['drinkingWaterSource'] as String,
            drinkingWaterProvisionMode:
                row['drinkingWaterProvisionMode'] as String,
            toiletLockSystemAvailable:
                row['toiletLockSystemAvailable'] as String,
            specialNeedsToiletAvailable:
                row['specialNeedsToiletAvailable'] as String,
            studentsCanLockToilet: row['studentsCanLockToilet'] as String,
            soapAvailableAtHandWash: row['soapAvailableAtHandWash'] as String,
            functionalStudentToilets: row['functionalStudentToilets'] as int,
            nonFunctionalStudentToilets:
                row['nonFunctionalStudentToilets'] as int,
            functionalStaffToilets: row['functionalStaffToilets'] as int,
            nonFunctionalStaffToilets: row['nonFunctionalStaffToilets'] as int,
            firstAidItemsAvailable: row['firstAidItemsAvailable'] as String,
            libraryBooksCount: row['libraryBooksCount'] as int,
            sportsEquipmentAvailable: row['sportsEquipmentAvailable'] as String,
            treePlantationCount: row['treePlantationCount'] as int,
            internetConnectionType: row['internetConnectionType'] as String,
            internetSignalCoverage: row['internetSignalCoverage'] as String,
            playGroundArea: row['playGroundArea'] as int,
            computerLabAvailable: row['computerLabAvailable'] as String,
            computerLabAttendantAvailable:
                row['computerLabAttendantAvailable'] as String,
            chemistryLabAvailable: row['chemistryLabAvailable'] as String,
            chemistryLabAttendantAvailable:
                row['chemistryLabAttendantAvailable'] as String,
            biologyLabAvailable: row['biologyLabAvailable'] as String,
            biologyLabAttendantAvailable:
                row['biologyLabAttendantAvailable'] as String,
            scienceLabAvailable: row['scienceLabAvailable'] as String,
            scienceLabAttendantAvailable:
                row['scienceLabAttendantAvailable'] as String,
            physicsLabAvailable: row['physicsLabAvailable'] as String,
            physicsLabAttendantAvailable:
                row['physicsLabAttendantAvailable'] as String,
            homeEconomicsLabAvailable:
                row['homeEconomicsLabAvailable'] as String,
            homeEconomicsLabAttendantAvailable:
                row['homeEconomicsLabAttendantAvailable'] as String,
            ictFacilityAvailable: row['ictFacilityAvailable'] as String,
            digitalFacilityForOnlineTeaching:
                row['digitalFacilityForOnlineTeaching'] as String,
            medicalFirstAidBox: row['medicalFirstAidBox'] as String,
            playGround: row['playGround'] as String,
            library: row['library'] as String,
            sportsEquipment: row['sportsEquipment'] as String,
            treePlantation: row['treePlantation'] as String,
            internetConnection: row['internetConnection'] as String,
            mobileServiceAvailable: row['mobileServiceAvailable'] as String,
            hostel: row['hostel'] as String,
            canteen: row['canteen'] as String,
            auditorium: row['auditorium'] as String,
            noOfHostelRooms: row['noOfHostelRooms'] as String,
            canteenAdministratedBy: row['canteenAdministratedBy'] as String,
            auditoriumScreenSoundSystem:
                row['auditoriumScreenSoundSystem'] as String,
            blackboardsWorking: row['blackboardsWorking'] as int,
            whiteBoardsWorking: row['whiteBoardsWorking'] as int,
            smartBoardWorking: row['smartBoardWorking'] as int,
            noticeBoardWorking: row['noticeBoardWorking'] as int,
            studentChairsSingleDeskWorking:
                row['studentChairsSingleDeskWorking'] as int,
            twoSeaterStudentDeskWorking:
                row['twoSeaterStudentDeskWorking'] as int,
            threeSeaterStudentDeskWorking:
                row['threeSeaterStudentDeskWorking'] as int,
            studentBenchesWorking: row['studentBenchesWorking'] as int,
            teacherChairsWorking: row['teacherChairsWorking'] as int,
            teacherTablesWorking: row['teacherTablesWorking'] as int,
            almirahsWorking: row['almirahsWorking'] as int,
            computersForLabWorking: row['computersForLabWorking'] as int,
            computersForOfficeWorking: row['computersForOfficeWorking'] as int,
            tabletSmartPhoneWorking: row['tabletSmartPhoneWorking'] as int,
            laptopChromebookWorking: row['laptopChromebookWorking'] as int,
            fireExtinguisherWorking: row['fireExtinguisherWorking'] as int,
            scannerWorking: row['scannerWorking'] as int,
            printerWorking: row['printerWorking'] as int,
            multiMediaProjectorWorking:
                row['multiMediaProjectorWorking'] as int,
            ledTvForStudentWorking: row['ledTvForStudentWorking'] as int,
            blackboardsRepairable: row['blackboardsRepairable'] as int,
            whiteBoardsRepairable: row['whiteBoardsRepairable'] as int,
            smartBoardRepairable: row['smartBoardRepairable'] as int,
            noticeBoardRepairable: row['noticeBoardRepairable'] as int,
            studentChairsSingleDeskRepairable: row['studentChairsSingleDeskRepairable'] as int,
            twoSeaterStudentDeskRepairable: row['twoSeaterStudentDeskRepairable'] as int,
            threeSeaterStudentDeskRepairable: row['threeSeaterStudentDeskRepairable'] as int,
            studentBenchesRepairable: row['studentBenchesRepairable'] as int,
            teacherChairsRepairable: row['teacherChairsRepairable'] as int,
            teacherTablesRepairable: row['teacherTablesRepairable'] as int,
            almirahsRepairable: row['almirahsRepairable'] as int,
            computersForLabRepairable: row['computersForLabRepairable'] as int,
            computersForOfficeRepairable: row['computersForOfficeRepairable'] as int,
            tabletSmartPhoneRepairable: row['tabletSmartPhoneRepairable'] as int,
            laptopChromebookRepairable: row['laptopChromebookRepairable'] as int,
            fireExtinguisherRepairable: row['fireExtinguisherRepairable'] as int,
            scannerRepairable: row['scannerRepairable'] as int,
            printerRepairable: row['printerRepairable'] as int,
            multiMediaProjectorRepairable: row['multiMediaProjectorRepairable'] as int,
            ledTvForStudentRepairable: row['ledTvForStudentRepairable'] as int,
            blackboardsTotal: row['blackboardsTotal'] as int,
            whiteBoardsTotal: row['whiteBoardsTotal'] as int,
            smartBoardTotal: row['smartBoardTotal'] as int,
            noticeBoardTotal: row['noticeBoardTotal'] as int,
            studentChairsSingleDeskTotal: row['studentChairsSingleDeskTotal'] as int,
            twoSeaterStudentDeskTotal: row['twoSeaterStudentDeskTotal'] as int,
            threeSeaterStudentDeskTotal: row['threeSeaterStudentDeskTotal'] as int,
            studentBenchesTotal: row['studentBenchesTotal'] as int,
            teacherChairsTotal: row['teacherChairsTotal'] as int,
            teacherTablesTotal: row['teacherTablesTotal'] as int,
            almirahsTotal: row['almirahsTotal'] as int,
            computersForLabTotal: row['computersForLabTotal'] as int,
            computersForOfficeTotal: row['computersForOfficeTotal'] as int,
            tabletSmartPhoneTotal: row['tabletSmartPhoneTotal'] as int,
            laptopChromebookTotal: row['laptopChromebookTotal'] as int,
            fireExtinguisherTotal: row['fireExtinguisherTotal'] as int,
            scannerTotal: row['scannerTotal'] as int,
            printerTotal: row['printerTotal'] as int,
            multiMediaProjectorTotal: row['multiMediaProjectorTotal'] as int,
            ledTvForStudentTotal: row['ledTvForStudentTotal'] as int));
  }

  @override
  Future<AscSectionCEntity?> findSectionCEntityById(int id) async {
    return _queryAdapter.query('SELECT * FROM SectionCEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionCEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            electricityAvailable: row['electricityAvailable'] as String,
            reasonForNoElectricity: row['reasonForNoElectricity'] as String,
            statusOfElectrification: row['statusOfElectrification'] as String,
            electricitySource: row['electricitySource'] as String,
            meterDetails: row['meterDetails'] as String,
            noOfSolarPlates: row['noOfSolarPlates'] as int,
            boundaryWallAvailable: row['boundaryWallAvailable'] as String,
            heightOfBoundaryWall: row['heightOfBoundaryWall'] as String,
            conditionOfBoundaryWall: row['conditionOfBoundaryWall'] as String,
            waterAvailable: row['waterAvailable'] as String,
            studentToiletFacility: row['studentToiletFacility'] as String,
            staffToiletFacility: row['staffToiletFacility'] as String,
            functionalToiletConditions:
                row['functionalToiletConditions'] as String,
            nonFunctionalToiletReasons:
                row['nonFunctionalToiletReasons'] as String,
            rampAvailable: row['rampAvailable'] as String,
            handWashFacility: row['handWashFacility'] as String,
            drinkingWaterSource: row['drinkingWaterSource'] as String,
            drinkingWaterProvisionMode:
                row['drinkingWaterProvisionMode'] as String,
            toiletLockSystemAvailable:
                row['toiletLockSystemAvailable'] as String,
            specialNeedsToiletAvailable:
                row['specialNeedsToiletAvailable'] as String,
            studentsCanLockToilet: row['studentsCanLockToilet'] as String,
            soapAvailableAtHandWash: row['soapAvailableAtHandWash'] as String,
            functionalStudentToilets: row['functionalStudentToilets'] as int,
            nonFunctionalStudentToilets:
                row['nonFunctionalStudentToilets'] as int,
            functionalStaffToilets: row['functionalStaffToilets'] as int,
            nonFunctionalStaffToilets: row['nonFunctionalStaffToilets'] as int,
            firstAidItemsAvailable: row['firstAidItemsAvailable'] as String,
            libraryBooksCount: row['libraryBooksCount'] as int,
            sportsEquipmentAvailable: row['sportsEquipmentAvailable'] as String,
            treePlantationCount: row['treePlantationCount'] as int,
            internetConnectionType: row['internetConnectionType'] as String,
            internetSignalCoverage: row['internetSignalCoverage'] as String,
            playGroundArea: row['playGroundArea'] as int,
            computerLabAvailable: row['computerLabAvailable'] as String,
            computerLabAttendantAvailable:
                row['computerLabAttendantAvailable'] as String,
            chemistryLabAvailable: row['chemistryLabAvailable'] as String,
            chemistryLabAttendantAvailable:
                row['chemistryLabAttendantAvailable'] as String,
            biologyLabAvailable: row['biologyLabAvailable'] as String,
            biologyLabAttendantAvailable:
                row['biologyLabAttendantAvailable'] as String,
            scienceLabAvailable: row['scienceLabAvailable'] as String,
            scienceLabAttendantAvailable:
                row['scienceLabAttendantAvailable'] as String,
            physicsLabAvailable: row['physicsLabAvailable'] as String,
            physicsLabAttendantAvailable:
                row['physicsLabAttendantAvailable'] as String,
            homeEconomicsLabAvailable:
                row['homeEconomicsLabAvailable'] as String,
            homeEconomicsLabAttendantAvailable:
                row['homeEconomicsLabAttendantAvailable'] as String,
            ictFacilityAvailable: row['ictFacilityAvailable'] as String,
            digitalFacilityForOnlineTeaching:
                row['digitalFacilityForOnlineTeaching'] as String,
            medicalFirstAidBox: row['medicalFirstAidBox'] as String,
            playGround: row['playGround'] as String,
            library: row['library'] as String,
            sportsEquipment: row['sportsEquipment'] as String,
            treePlantation: row['treePlantation'] as String,
            internetConnection: row['internetConnection'] as String,
            mobileServiceAvailable: row['mobileServiceAvailable'] as String,
            hostel: row['hostel'] as String,
            canteen: row['canteen'] as String,
            auditorium: row['auditorium'] as String,
            noOfHostelRooms: row['noOfHostelRooms'] as String,
            canteenAdministratedBy: row['canteenAdministratedBy'] as String,
            auditoriumScreenSoundSystem:
                row['auditoriumScreenSoundSystem'] as String,
            blackboardsWorking: row['blackboardsWorking'] as int,
            whiteBoardsWorking: row['whiteBoardsWorking'] as int,
            smartBoardWorking: row['smartBoardWorking'] as int,
            noticeBoardWorking: row['noticeBoardWorking'] as int,
            studentChairsSingleDeskWorking:
                row['studentChairsSingleDeskWorking'] as int,
            twoSeaterStudentDeskWorking:
                row['twoSeaterStudentDeskWorking'] as int,
            threeSeaterStudentDeskWorking:
                row['threeSeaterStudentDeskWorking'] as int,
            studentBenchesWorking: row['studentBenchesWorking'] as int,
            teacherChairsWorking: row['teacherChairsWorking'] as int,
            teacherTablesWorking: row['teacherTablesWorking'] as int,
            almirahsWorking: row['almirahsWorking'] as int,
            computersForLabWorking: row['computersForLabWorking'] as int,
            computersForOfficeWorking: row['computersForOfficeWorking'] as int,
            tabletSmartPhoneWorking: row['tabletSmartPhoneWorking'] as int,
            laptopChromebookWorking: row['laptopChromebookWorking'] as int,
            fireExtinguisherWorking: row['fireExtinguisherWorking'] as int,
            scannerWorking: row['scannerWorking'] as int,
            printerWorking: row['printerWorking'] as int,
            multiMediaProjectorWorking:
                row['multiMediaProjectorWorking'] as int,
            ledTvForStudentWorking: row['ledTvForStudentWorking'] as int,
            blackboardsRepairable: row['blackboardsRepairable'] as int,
            whiteBoardsRepairable: row['whiteBoardsRepairable'] as int,
            smartBoardRepairable: row['smartBoardRepairable'] as int,
            noticeBoardRepairable: row['noticeBoardRepairable'] as int,
            studentChairsSingleDeskRepairable:
                row['studentChairsSingleDeskRepairable'] as int,
            twoSeaterStudentDeskRepairable:
                row['twoSeaterStudentDeskRepairable'] as int,
            threeSeaterStudentDeskRepairable: row['threeSeaterStudentDeskRepairable'] as int,
            studentBenchesRepairable: row['studentBenchesRepairable'] as int,
            teacherChairsRepairable: row['teacherChairsRepairable'] as int,
            teacherTablesRepairable: row['teacherTablesRepairable'] as int,
            almirahsRepairable: row['almirahsRepairable'] as int,
            computersForLabRepairable: row['computersForLabRepairable'] as int,
            computersForOfficeRepairable: row['computersForOfficeRepairable'] as int,
            tabletSmartPhoneRepairable: row['tabletSmartPhoneRepairable'] as int,
            laptopChromebookRepairable: row['laptopChromebookRepairable'] as int,
            fireExtinguisherRepairable: row['fireExtinguisherRepairable'] as int,
            scannerRepairable: row['scannerRepairable'] as int,
            printerRepairable: row['printerRepairable'] as int,
            multiMediaProjectorRepairable: row['multiMediaProjectorRepairable'] as int,
            ledTvForStudentRepairable: row['ledTvForStudentRepairable'] as int,
            blackboardsTotal: row['blackboardsTotal'] as int,
            whiteBoardsTotal: row['whiteBoardsTotal'] as int,
            smartBoardTotal: row['smartBoardTotal'] as int,
            noticeBoardTotal: row['noticeBoardTotal'] as int,
            studentChairsSingleDeskTotal: row['studentChairsSingleDeskTotal'] as int,
            twoSeaterStudentDeskTotal: row['twoSeaterStudentDeskTotal'] as int,
            threeSeaterStudentDeskTotal: row['threeSeaterStudentDeskTotal'] as int,
            studentBenchesTotal: row['studentBenchesTotal'] as int,
            teacherChairsTotal: row['teacherChairsTotal'] as int,
            teacherTablesTotal: row['teacherTablesTotal'] as int,
            almirahsTotal: row['almirahsTotal'] as int,
            computersForLabTotal: row['computersForLabTotal'] as int,
            computersForOfficeTotal: row['computersForOfficeTotal'] as int,
            tabletSmartPhoneTotal: row['tabletSmartPhoneTotal'] as int,
            laptopChromebookTotal: row['laptopChromebookTotal'] as int,
            fireExtinguisherTotal: row['fireExtinguisherTotal'] as int,
            scannerTotal: row['scannerTotal'] as int,
            printerTotal: row['printerTotal'] as int,
            multiMediaProjectorTotal: row['multiMediaProjectorTotal'] as int,
            ledTvForStudentTotal: row['ledTvForStudentTotal'] as int),
        arguments: [id]);
  }

  @override
  Future<AscSectionCEntity?> findSectionCEntityByASCId(int ascId) async {
    return _queryAdapter.query('SELECT * FROM SectionCEntity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionCEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            electricityAvailable: row['electricityAvailable'] as String,
            reasonForNoElectricity: row['reasonForNoElectricity'] as String,
            statusOfElectrification: row['statusOfElectrification'] as String,
            electricitySource: row['electricitySource'] as String,
            meterDetails: row['meterDetails'] as String,
            noOfSolarPlates: row['noOfSolarPlates'] as int,
            boundaryWallAvailable: row['boundaryWallAvailable'] as String,
            heightOfBoundaryWall: row['heightOfBoundaryWall'] as String,
            conditionOfBoundaryWall: row['conditionOfBoundaryWall'] as String,
            waterAvailable: row['waterAvailable'] as String,
            studentToiletFacility: row['studentToiletFacility'] as String,
            staffToiletFacility: row['staffToiletFacility'] as String,
            functionalToiletConditions:
                row['functionalToiletConditions'] as String,
            nonFunctionalToiletReasons:
                row['nonFunctionalToiletReasons'] as String,
            rampAvailable: row['rampAvailable'] as String,
            handWashFacility: row['handWashFacility'] as String,
            drinkingWaterSource: row['drinkingWaterSource'] as String,
            drinkingWaterProvisionMode:
                row['drinkingWaterProvisionMode'] as String,
            toiletLockSystemAvailable:
                row['toiletLockSystemAvailable'] as String,
            specialNeedsToiletAvailable:
                row['specialNeedsToiletAvailable'] as String,
            studentsCanLockToilet: row['studentsCanLockToilet'] as String,
            soapAvailableAtHandWash: row['soapAvailableAtHandWash'] as String,
            functionalStudentToilets: row['functionalStudentToilets'] as int,
            nonFunctionalStudentToilets:
                row['nonFunctionalStudentToilets'] as int,
            functionalStaffToilets: row['functionalStaffToilets'] as int,
            nonFunctionalStaffToilets: row['nonFunctionalStaffToilets'] as int,
            firstAidItemsAvailable: row['firstAidItemsAvailable'] as String,
            libraryBooksCount: row['libraryBooksCount'] as int,
            sportsEquipmentAvailable: row['sportsEquipmentAvailable'] as String,
            treePlantationCount: row['treePlantationCount'] as int,
            internetConnectionType: row['internetConnectionType'] as String,
            internetSignalCoverage: row['internetSignalCoverage'] as String,
            playGroundArea: row['playGroundArea'] as int,
            computerLabAvailable: row['computerLabAvailable'] as String,
            computerLabAttendantAvailable:
                row['computerLabAttendantAvailable'] as String,
            chemistryLabAvailable: row['chemistryLabAvailable'] as String,
            chemistryLabAttendantAvailable:
                row['chemistryLabAttendantAvailable'] as String,
            biologyLabAvailable: row['biologyLabAvailable'] as String,
            biologyLabAttendantAvailable:
                row['biologyLabAttendantAvailable'] as String,
            scienceLabAvailable: row['scienceLabAvailable'] as String,
            scienceLabAttendantAvailable:
                row['scienceLabAttendantAvailable'] as String,
            physicsLabAvailable: row['physicsLabAvailable'] as String,
            physicsLabAttendantAvailable:
                row['physicsLabAttendantAvailable'] as String,
            homeEconomicsLabAvailable:
                row['homeEconomicsLabAvailable'] as String,
            homeEconomicsLabAttendantAvailable:
                row['homeEconomicsLabAttendantAvailable'] as String,
            ictFacilityAvailable: row['ictFacilityAvailable'] as String,
            digitalFacilityForOnlineTeaching:
                row['digitalFacilityForOnlineTeaching'] as String,
            medicalFirstAidBox: row['medicalFirstAidBox'] as String,
            playGround: row['playGround'] as String,
            library: row['library'] as String,
            sportsEquipment: row['sportsEquipment'] as String,
            treePlantation: row['treePlantation'] as String,
            internetConnection: row['internetConnection'] as String,
            mobileServiceAvailable: row['mobileServiceAvailable'] as String,
            hostel: row['hostel'] as String,
            canteen: row['canteen'] as String,
            auditorium: row['auditorium'] as String,
            noOfHostelRooms: row['noOfHostelRooms'] as String,
            canteenAdministratedBy: row['canteenAdministratedBy'] as String,
            auditoriumScreenSoundSystem:
                row['auditoriumScreenSoundSystem'] as String,
            blackboardsWorking: row['blackboardsWorking'] as int,
            whiteBoardsWorking: row['whiteBoardsWorking'] as int,
            smartBoardWorking: row['smartBoardWorking'] as int,
            noticeBoardWorking: row['noticeBoardWorking'] as int,
            studentChairsSingleDeskWorking:
                row['studentChairsSingleDeskWorking'] as int,
            twoSeaterStudentDeskWorking:
                row['twoSeaterStudentDeskWorking'] as int,
            threeSeaterStudentDeskWorking:
                row['threeSeaterStudentDeskWorking'] as int,
            studentBenchesWorking: row['studentBenchesWorking'] as int,
            teacherChairsWorking: row['teacherChairsWorking'] as int,
            teacherTablesWorking: row['teacherTablesWorking'] as int,
            almirahsWorking: row['almirahsWorking'] as int,
            computersForLabWorking: row['computersForLabWorking'] as int,
            computersForOfficeWorking: row['computersForOfficeWorking'] as int,
            tabletSmartPhoneWorking: row['tabletSmartPhoneWorking'] as int,
            laptopChromebookWorking: row['laptopChromebookWorking'] as int,
            fireExtinguisherWorking: row['fireExtinguisherWorking'] as int,
            scannerWorking: row['scannerWorking'] as int,
            printerWorking: row['printerWorking'] as int,
            multiMediaProjectorWorking:
                row['multiMediaProjectorWorking'] as int,
            ledTvForStudentWorking: row['ledTvForStudentWorking'] as int,
            blackboardsRepairable: row['blackboardsRepairable'] as int,
            whiteBoardsRepairable: row['whiteBoardsRepairable'] as int,
            smartBoardRepairable: row['smartBoardRepairable'] as int,
            noticeBoardRepairable: row['noticeBoardRepairable'] as int,
            studentChairsSingleDeskRepairable:
                row['studentChairsSingleDeskRepairable'] as int,
            twoSeaterStudentDeskRepairable:
                row['twoSeaterStudentDeskRepairable'] as int,
            threeSeaterStudentDeskRepairable: row['threeSeaterStudentDeskRepairable'] as int,
            studentBenchesRepairable: row['studentBenchesRepairable'] as int,
            teacherChairsRepairable: row['teacherChairsRepairable'] as int,
            teacherTablesRepairable: row['teacherTablesRepairable'] as int,
            almirahsRepairable: row['almirahsRepairable'] as int,
            computersForLabRepairable: row['computersForLabRepairable'] as int,
            computersForOfficeRepairable: row['computersForOfficeRepairable'] as int,
            tabletSmartPhoneRepairable: row['tabletSmartPhoneRepairable'] as int,
            laptopChromebookRepairable: row['laptopChromebookRepairable'] as int,
            fireExtinguisherRepairable: row['fireExtinguisherRepairable'] as int,
            scannerRepairable: row['scannerRepairable'] as int,
            printerRepairable: row['printerRepairable'] as int,
            multiMediaProjectorRepairable: row['multiMediaProjectorRepairable'] as int,
            ledTvForStudentRepairable: row['ledTvForStudentRepairable'] as int,
            blackboardsTotal: row['blackboardsTotal'] as int,
            whiteBoardsTotal: row['whiteBoardsTotal'] as int,
            smartBoardTotal: row['smartBoardTotal'] as int,
            noticeBoardTotal: row['noticeBoardTotal'] as int,
            studentChairsSingleDeskTotal: row['studentChairsSingleDeskTotal'] as int,
            twoSeaterStudentDeskTotal: row['twoSeaterStudentDeskTotal'] as int,
            threeSeaterStudentDeskTotal: row['threeSeaterStudentDeskTotal'] as int,
            studentBenchesTotal: row['studentBenchesTotal'] as int,
            teacherChairsTotal: row['teacherChairsTotal'] as int,
            teacherTablesTotal: row['teacherTablesTotal'] as int,
            almirahsTotal: row['almirahsTotal'] as int,
            computersForLabTotal: row['computersForLabTotal'] as int,
            computersForOfficeTotal: row['computersForOfficeTotal'] as int,
            tabletSmartPhoneTotal: row['tabletSmartPhoneTotal'] as int,
            laptopChromebookTotal: row['laptopChromebookTotal'] as int,
            fireExtinguisherTotal: row['fireExtinguisherTotal'] as int,
            scannerTotal: row['scannerTotal'] as int,
            printerTotal: row['printerTotal'] as int,
            multiMediaProjectorTotal: row['multiMediaProjectorTotal'] as int,
            ledTvForStudentTotal: row['ledTvForStudentTotal'] as int),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteCFById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM SectionCEntity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<int> insertCF(AscSectionCEntity cf) {
    return _ascSectionCEntityInsertionAdapter.insertAndReturnId(
        cf, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateCF(AscSectionCEntity cf) async {
    await _ascSectionCEntityUpdateAdapter.update(cf, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteCF(AscSectionCEntity cf) async {
    await _ascSectionCEntityDeletionAdapter.delete(cf);
  }
}

class _$AscSectionDDao extends AscSectionDDao {
  _$AscSectionDDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionDEntityInsertionAdapter = InsertionAdapter(
            database,
            'asc_section_d_entity',
            (AscSectionDEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'studentsWithBirthCertificate':
                      item.studentsWithBirthCertificate,
                  'studentsWithBForm': item.studentsWithBForm,
                  'classOneWithEceLastYear': item.classOneWithEceLastYear,
                  'classOneWithKachiLastYear': item.classOneWithKachiLastYear,
                  'sindhiMediumEnrollment': item.sindhiMediumEnrollment,
                  'urduMediumEnrollment': item.urduMediumEnrollment,
                  'englishMediumEnrollment': item.englishMediumEnrollment,
                  'boysSindhi': item.boysSindhi,
                  'girlsSindhi': item.girlsSindhi,
                  'totalSindhi': item.totalSindhi,
                  'muslimSindhi': item.muslimSindhi,
                  'nonMuslimSindhi': item.nonMuslimSindhi,
                  'boysUrdu': item.boysUrdu,
                  'girlsUrdu': item.girlsUrdu,
                  'totalUrdu': item.totalUrdu,
                  'muslimUrdu': item.muslimUrdu,
                  'nonMuslimUrdu': item.nonMuslimUrdu,
                  'boysEnglish': item.boysEnglish,
                  'girlsEnglish': item.girlsEnglish,
                  'totalEnglish': item.totalEnglish,
                  'muslimEnglish': item.muslimEnglish,
                  'nonMuslimEnglish': item.nonMuslimEnglish,
                  'urduMotherTongue': item.urduMotherTongue,
                  'sindhiMotherTongue': item.sindhiMotherTongue,
                  'repeaterBoys': item.repeaterBoys,
                  'repeaterGirls': item.repeaterGirls,
                  'totalRepeaters': item.totalRepeaters
                }),
        _ascSectionDEntityUpdateAdapter = UpdateAdapter(
            database,
            'asc_section_d_entity',
            ['id'],
            (AscSectionDEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'studentsWithBirthCertificate':
                      item.studentsWithBirthCertificate,
                  'studentsWithBForm': item.studentsWithBForm,
                  'classOneWithEceLastYear': item.classOneWithEceLastYear,
                  'classOneWithKachiLastYear': item.classOneWithKachiLastYear,
                  'sindhiMediumEnrollment': item.sindhiMediumEnrollment,
                  'urduMediumEnrollment': item.urduMediumEnrollment,
                  'englishMediumEnrollment': item.englishMediumEnrollment,
                  'boysSindhi': item.boysSindhi,
                  'girlsSindhi': item.girlsSindhi,
                  'totalSindhi': item.totalSindhi,
                  'muslimSindhi': item.muslimSindhi,
                  'nonMuslimSindhi': item.nonMuslimSindhi,
                  'boysUrdu': item.boysUrdu,
                  'girlsUrdu': item.girlsUrdu,
                  'totalUrdu': item.totalUrdu,
                  'muslimUrdu': item.muslimUrdu,
                  'nonMuslimUrdu': item.nonMuslimUrdu,
                  'boysEnglish': item.boysEnglish,
                  'girlsEnglish': item.girlsEnglish,
                  'totalEnglish': item.totalEnglish,
                  'muslimEnglish': item.muslimEnglish,
                  'nonMuslimEnglish': item.nonMuslimEnglish,
                  'urduMotherTongue': item.urduMotherTongue,
                  'sindhiMotherTongue': item.sindhiMotherTongue,
                  'repeaterBoys': item.repeaterBoys,
                  'repeaterGirls': item.repeaterGirls,
                  'totalRepeaters': item.totalRepeaters
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionDEntity> _ascSectionDEntityInsertionAdapter;

  final UpdateAdapter<AscSectionDEntity> _ascSectionDEntityUpdateAdapter;

  @override
  Future<AscSectionDEntity?> findAscSectionDByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_d_entity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionDEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            studentsWithBirthCertificate:
                row['studentsWithBirthCertificate'] as String,
            studentsWithBForm: row['studentsWithBForm'] as String,
            classOneWithEceLastYear: row['classOneWithEceLastYear'] as String,
            classOneWithKachiLastYear:
                row['classOneWithKachiLastYear'] as String,
            sindhiMediumEnrollment: row['sindhiMediumEnrollment'] as String,
            urduMediumEnrollment: row['urduMediumEnrollment'] as String,
            englishMediumEnrollment: row['englishMediumEnrollment'] as String,
            boysSindhi: row['boysSindhi'] as String,
            girlsSindhi: row['girlsSindhi'] as String,
            totalSindhi: row['totalSindhi'] as String,
            muslimSindhi: row['muslimSindhi'] as String,
            nonMuslimSindhi: row['nonMuslimSindhi'] as String,
            boysUrdu: row['boysUrdu'] as String,
            girlsUrdu: row['girlsUrdu'] as String,
            totalUrdu: row['totalUrdu'] as String,
            muslimUrdu: row['muslimUrdu'] as String,
            nonMuslimUrdu: row['nonMuslimUrdu'] as String,
            boysEnglish: row['boysEnglish'] as String,
            girlsEnglish: row['girlsEnglish'] as String,
            totalEnglish: row['totalEnglish'] as String,
            muslimEnglish: row['muslimEnglish'] as String,
            nonMuslimEnglish: row['nonMuslimEnglish'] as String,
            urduMotherTongue: row['urduMotherTongue'] as String,
            sindhiMotherTongue: row['sindhiMotherTongue'] as String,
            repeaterBoys: row['repeaterBoys'] as String,
            repeaterGirls: row['repeaterGirls'] as String,
            totalRepeaters: row['totalRepeaters'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteAscSectionDByAscId(int ascId) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM asc_section_d_entity WHERE asc_id = ?1',
        arguments: [ascId]);
  }

  @override
  Future<int> insertAscSectionD(AscSectionDEntity ascSectionD) {
    return _ascSectionDEntityInsertionAdapter.insertAndReturnId(
        ascSectionD, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateAscSectionD(AscSectionDEntity ascSectionD) async {
    await _ascSectionDEntityUpdateAdapter.update(
        ascSectionD, OnConflictStrategy.replace);
  }
}

class _$AscSectionEDao extends AscSectionEDao {
  _$AscSectionEDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionEEntityInsertionAdapter = InsertionAdapter(
            database,
            'asc_section_e_entity',
            (AscSectionEEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'isMinorityStudentsEnrolled': item.isMinorityStudentsEnrolled,
                  'minorityBoysEnrolled': item.minorityBoysEnrolled,
                  'minorityGirlsEnrolled': item.minorityGirlsEnrolled,
                  'hasStudentsWithRefugee': item.hasStudentsWithRefugee,
                  'studentsWithRefugee': item.studentsWithRefugee,
                  'hasStudentWithSeeingDifficulty':
                      item.hasStudentWithSeeingDifficulty,
                  'studentsWithSeeingDifficultySome':
                      item.studentsWithSeeingDifficultySome,
                  'studentsWithSeeingDifficultyLot':
                      item.studentsWithSeeingDifficultyLot,
                  'studentsWithSeeingDifficultyAll':
                      item.studentsWithSeeingDifficultyAll,
                  'hasStudentsWithHearingDifficulty':
                      item.hasStudentsWithHearingDifficulty,
                  'studentsWithHearingDifficultySome':
                      item.studentsWithHearingDifficultySome,
                  'studentsWithHearingDifficultyLot':
                      item.studentsWithHearingDifficultyLot,
                  'studentsWithHearingDifficultyAll':
                      item.studentsWithHearingDifficultyAll,
                  'hasStudentsWithWalkingDifficulty':
                      item.hasStudentsWithWalkingDifficulty,
                  'studentsWithWalkingDifficultySome':
                      item.studentsWithWalkingDifficultySome,
                  'studentsWithWalkingDifficultyLot':
                      item.studentsWithWalkingDifficultyLot,
                  'studentsWithWalkingDifficultyAll':
                      item.studentsWithWalkingDifficultyAll,
                  'hasStudentsWithRememberingDifficulty':
                      item.hasStudentsWithRememberingDifficulty,
                  'studentsWithRememberingDifficultySome':
                      item.studentsWithRememberingDifficultySome,
                  'studentsWithRememberingDifficultyLot':
                      item.studentsWithRememberingDifficultyLot,
                  'studentsWithRememberingDifficultyAll':
                      item.studentsWithRememberingDifficultyAll,
                  'hasTeachersTrainedForSpecialChildren':
                      item.hasTeachersTrainedForSpecialChildren,
                  'receivedSpecialChildrenLearningMaterial':
                      item.receivedSpecialChildrenLearningMaterial,
                  'specialChildrenLearningMaterialSpecify':
                      item.specialChildrenLearningMaterialSpecify,
                  'studentsWithAgeThree': item.studentsWithAgeThree,
                  'studentsWithAgeFour': item.studentsWithAgeFour,
                  'studentsWithAgeFive': item.studentsWithAgeFive,
                  'studentsWithAgeSix': item.studentsWithAgeSix,
                  'studentsWithAgeSeven': item.studentsWithAgeSeven,
                  'studentsWithAgeEight': item.studentsWithAgeEight,
                  'studentsWithAgeNine': item.studentsWithAgeNine,
                  'studentsWithAgeTen': item.studentsWithAgeTen,
                  'studentsWithAgeEleven': item.studentsWithAgeEleven,
                  'studentsWithAgeTwelve': item.studentsWithAgeTwelve,
                  'studentsWithAgeThirteen': item.studentsWithAgeThirteen,
                  'studentsWithAgeFourteen': item.studentsWithAgeFourteen,
                  'studentsWithAgeFifteen': item.studentsWithAgeFifteen,
                  'studentsWithAgeSixteen': item.studentsWithAgeSixteen
                }),
        _ascSectionEEntityUpdateAdapter = UpdateAdapter(
            database,
            'asc_section_e_entity',
            ['id'],
            (AscSectionEEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'isMinorityStudentsEnrolled': item.isMinorityStudentsEnrolled,
                  'minorityBoysEnrolled': item.minorityBoysEnrolled,
                  'minorityGirlsEnrolled': item.minorityGirlsEnrolled,
                  'hasStudentsWithRefugee': item.hasStudentsWithRefugee,
                  'studentsWithRefugee': item.studentsWithRefugee,
                  'hasStudentWithSeeingDifficulty':
                      item.hasStudentWithSeeingDifficulty,
                  'studentsWithSeeingDifficultySome':
                      item.studentsWithSeeingDifficultySome,
                  'studentsWithSeeingDifficultyLot':
                      item.studentsWithSeeingDifficultyLot,
                  'studentsWithSeeingDifficultyAll':
                      item.studentsWithSeeingDifficultyAll,
                  'hasStudentsWithHearingDifficulty':
                      item.hasStudentsWithHearingDifficulty,
                  'studentsWithHearingDifficultySome':
                      item.studentsWithHearingDifficultySome,
                  'studentsWithHearingDifficultyLot':
                      item.studentsWithHearingDifficultyLot,
                  'studentsWithHearingDifficultyAll':
                      item.studentsWithHearingDifficultyAll,
                  'hasStudentsWithWalkingDifficulty':
                      item.hasStudentsWithWalkingDifficulty,
                  'studentsWithWalkingDifficultySome':
                      item.studentsWithWalkingDifficultySome,
                  'studentsWithWalkingDifficultyLot':
                      item.studentsWithWalkingDifficultyLot,
                  'studentsWithWalkingDifficultyAll':
                      item.studentsWithWalkingDifficultyAll,
                  'hasStudentsWithRememberingDifficulty':
                      item.hasStudentsWithRememberingDifficulty,
                  'studentsWithRememberingDifficultySome':
                      item.studentsWithRememberingDifficultySome,
                  'studentsWithRememberingDifficultyLot':
                      item.studentsWithRememberingDifficultyLot,
                  'studentsWithRememberingDifficultyAll':
                      item.studentsWithRememberingDifficultyAll,
                  'hasTeachersTrainedForSpecialChildren':
                      item.hasTeachersTrainedForSpecialChildren,
                  'receivedSpecialChildrenLearningMaterial':
                      item.receivedSpecialChildrenLearningMaterial,
                  'specialChildrenLearningMaterialSpecify':
                      item.specialChildrenLearningMaterialSpecify,
                  'studentsWithAgeThree': item.studentsWithAgeThree,
                  'studentsWithAgeFour': item.studentsWithAgeFour,
                  'studentsWithAgeFive': item.studentsWithAgeFive,
                  'studentsWithAgeSix': item.studentsWithAgeSix,
                  'studentsWithAgeSeven': item.studentsWithAgeSeven,
                  'studentsWithAgeEight': item.studentsWithAgeEight,
                  'studentsWithAgeNine': item.studentsWithAgeNine,
                  'studentsWithAgeTen': item.studentsWithAgeTen,
                  'studentsWithAgeEleven': item.studentsWithAgeEleven,
                  'studentsWithAgeTwelve': item.studentsWithAgeTwelve,
                  'studentsWithAgeThirteen': item.studentsWithAgeThirteen,
                  'studentsWithAgeFourteen': item.studentsWithAgeFourteen,
                  'studentsWithAgeFifteen': item.studentsWithAgeFifteen,
                  'studentsWithAgeSixteen': item.studentsWithAgeSixteen
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionEEntity> _ascSectionEEntityInsertionAdapter;

  final UpdateAdapter<AscSectionEEntity> _ascSectionEEntityUpdateAdapter;

  @override
  Future<AscSectionEEntity?> findAscSectionEByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_e_entity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionEEntity(
            ascId: row['asc_id'] as int?,
            id: row['id'] as int?,
            isMinorityStudentsEnrolled:
                row['isMinorityStudentsEnrolled'] as String,
            minorityBoysEnrolled: row['minorityBoysEnrolled'] as String,
            minorityGirlsEnrolled: row['minorityGirlsEnrolled'] as String,
            hasStudentsWithRefugee: row['hasStudentsWithRefugee'] as String,
            studentsWithRefugee: row['studentsWithRefugee'] as String,
            hasStudentWithSeeingDifficulty:
                row['hasStudentWithSeeingDifficulty'] as String,
            studentsWithSeeingDifficultySome:
                row['studentsWithSeeingDifficultySome'] as String,
            studentsWithSeeingDifficultyLot:
                row['studentsWithSeeingDifficultyLot'] as String,
            studentsWithSeeingDifficultyAll:
                row['studentsWithSeeingDifficultyAll'] as String,
            hasStudentsWithHearingDifficulty:
                row['hasStudentsWithHearingDifficulty'] as String,
            studentsWithHearingDifficultySome:
                row['studentsWithHearingDifficultySome'] as String,
            studentsWithHearingDifficultyLot:
                row['studentsWithHearingDifficultyLot'] as String,
            studentsWithHearingDifficultyAll:
                row['studentsWithHearingDifficultyAll'] as String,
            hasStudentsWithWalkingDifficulty:
                row['hasStudentsWithWalkingDifficulty'] as String,
            studentsWithWalkingDifficultySome:
                row['studentsWithWalkingDifficultySome'] as String,
            studentsWithWalkingDifficultyLot:
                row['studentsWithWalkingDifficultyLot'] as String,
            studentsWithWalkingDifficultyAll:
                row['studentsWithWalkingDifficultyAll'] as String,
            hasStudentsWithRememberingDifficulty:
                row['hasStudentsWithRememberingDifficulty'] as String,
            studentsWithRememberingDifficultySome:
                row['studentsWithRememberingDifficultySome'] as String,
            studentsWithRememberingDifficultyLot:
                row['studentsWithRememberingDifficultyLot'] as String,
            studentsWithRememberingDifficultyAll:
                row['studentsWithRememberingDifficultyAll'] as String,
            hasTeachersTrainedForSpecialChildren:
                row['hasTeachersTrainedForSpecialChildren'] as String,
            receivedSpecialChildrenLearningMaterial:
                row['receivedSpecialChildrenLearningMaterial'] as String,
            specialChildrenLearningMaterialSpecify:
                row['specialChildrenLearningMaterialSpecify'] as String,
            studentsWithAgeThree: row['studentsWithAgeThree'] as String,
            studentsWithAgeFour: row['studentsWithAgeFour'] as String,
            studentsWithAgeFive: row['studentsWithAgeFive'] as String,
            studentsWithAgeSix: row['studentsWithAgeSix'] as String,
            studentsWithAgeSeven: row['studentsWithAgeSeven'] as String,
            studentsWithAgeEight: row['studentsWithAgeEight'] as String,
            studentsWithAgeNine: row['studentsWithAgeNine'] as String,
            studentsWithAgeTen: row['studentsWithAgeTen'] as String,
            studentsWithAgeEleven: row['studentsWithAgeEleven'] as String,
            studentsWithAgeTwelve: row['studentsWithAgeTwelve'] as String,
            studentsWithAgeThirteen: row['studentsWithAgeThirteen'] as String,
            studentsWithAgeFourteen: row['studentsWithAgeFourteen'] as String,
            studentsWithAgeFifteen: row['studentsWithAgeFifteen'] as String,
            studentsWithAgeSixteen: row['studentsWithAgeSixteen'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteAscSectionEByAscId(int ascId) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM asc_section_e_entity WHERE asc_id = ?1',
        arguments: [ascId]);
  }

  @override
  Future<int> insertAscSectionE(AscSectionEEntity ascSectionD) {
    return _ascSectionEEntityInsertionAdapter.insertAndReturnId(
        ascSectionD, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateAscSectionE(AscSectionEEntity ascSectionD) async {
    await _ascSectionEEntityUpdateAdapter.update(
        ascSectionD, OnConflictStrategy.replace);
  }
}

class _$AscSectionFDao extends AscSectionFDao {
  _$AscSectionFDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionFEntityInsertionAdapter = InsertionAdapter(
            database,
            'asc_section_f_entity',
            (AscSectionFEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'costCenter': item.costCenter,
                  'isSMCReceived': item.isSMCReceived,
                  'totalSMCFundPrice': item.totalSMCFundPrice,
                  'infrastructurePrice': item.infrastructurePrice,
                  'learningMTPrice': item.learningMTPrice,
                  'cleanEnvironment': item.cleanEnvironment,
                  'totalUtilized': item.totalUtilized
                }),
        _ascSectionFEntityUpdateAdapter = UpdateAdapter(
            database,
            'asc_section_f_entity',
            ['id'],
            (AscSectionFEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'costCenter': item.costCenter,
                  'isSMCReceived': item.isSMCReceived,
                  'totalSMCFundPrice': item.totalSMCFundPrice,
                  'infrastructurePrice': item.infrastructurePrice,
                  'learningMTPrice': item.learningMTPrice,
                  'cleanEnvironment': item.cleanEnvironment,
                  'totalUtilized': item.totalUtilized
                }),
        _ascSectionFEntityDeletionAdapter = DeletionAdapter(
            database,
            'asc_section_f_entity',
            ['id'],
            (AscSectionFEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'costCenter': item.costCenter,
                  'isSMCReceived': item.isSMCReceived,
                  'totalSMCFundPrice': item.totalSMCFundPrice,
                  'infrastructurePrice': item.infrastructurePrice,
                  'learningMTPrice': item.learningMTPrice,
                  'cleanEnvironment': item.cleanEnvironment,
                  'totalUtilized': item.totalUtilized
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionFEntity> _ascSectionFEntityInsertionAdapter;

  final UpdateAdapter<AscSectionFEntity> _ascSectionFEntityUpdateAdapter;

  final DeletionAdapter<AscSectionFEntity> _ascSectionFEntityDeletionAdapter;

  @override
  Future<List<AscSectionFEntity>> findAllAscSectionFList() async {
    return _queryAdapter.queryList('SELECT * FROM asc_section_f_entity',
        mapper: (Map<String, Object?> row) => AscSectionFEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            costCenter: row['costCenter'] as String,
            isSMCReceived: row['isSMCReceived'] as String,
            totalSMCFundPrice: row['totalSMCFundPrice'] as String,
            infrastructurePrice: row['infrastructurePrice'] as String,
            learningMTPrice: row['learningMTPrice'] as String,
            cleanEnvironment: row['cleanEnvironment'] as String,
            totalUtilized: row['totalUtilized'] as String));
  }

  @override
  Future<AscSectionFEntity?> findAscSectionFById(int id) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_f_entity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionFEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            costCenter: row['costCenter'] as String,
            isSMCReceived: row['isSMCReceived'] as String,
            totalSMCFundPrice: row['totalSMCFundPrice'] as String,
            infrastructurePrice: row['infrastructurePrice'] as String,
            learningMTPrice: row['learningMTPrice'] as String,
            cleanEnvironment: row['cleanEnvironment'] as String,
            totalUtilized: row['totalUtilized'] as String),
        arguments: [id]);
  }

  @override
  Future<AscSectionFEntity?> findAscSectionFByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_f_entity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionFEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            costCenter: row['costCenter'] as String,
            isSMCReceived: row['isSMCReceived'] as String,
            totalSMCFundPrice: row['totalSMCFundPrice'] as String,
            infrastructurePrice: row['infrastructurePrice'] as String,
            learningMTPrice: row['learningMTPrice'] as String,
            cleanEnvironment: row['cleanEnvironment'] as String,
            totalUtilized: row['totalUtilized'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteAscSectionFById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM asc_section_f_entity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<int> insertAscSectionF(AscSectionFEntity ascSectionF) {
    return _ascSectionFEntityInsertionAdapter.insertAndReturnId(
        ascSectionF, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateAscSectionF(AscSectionFEntity ascSectionF) async {
    await _ascSectionFEntityUpdateAdapter.update(
        ascSectionF, OnConflictStrategy.replace);
  }

  @override
  Future<void> deleteAscSectionF(AscSectionFEntity ascSectionF) async {
    await _ascSectionFEntityDeletionAdapter.delete(ascSectionF);
  }
}

class _$AscSectionGDao extends AscSectionGDao {
  _$AscSectionGDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionGEntityInsertionAdapter = InsertionAdapter(
            database,
            'AscSectionGEntity',
            (AscSectionGEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'schoolAttackedDuringYear': item.schoolAttackedDuringYear,
                  'noOfAttacks': item.noOfAttacks,
                  'victimOfAttack': item.victimOfAttack,
                  'incidentRegisteredWithPolice':
                      item.incidentRegisteredWithPolice,
                  'anyIncidenceOfCorporalPunishment':
                      item.anyIncidenceOfCorporalPunishment,
                  'noOfComplaints': item.noOfComplaints,
                  'corporalPunishmentReported': item.corporalPunishmentReported
                }),
        _ascSectionGEntityUpdateAdapter = UpdateAdapter(
            database,
            'AscSectionGEntity',
            ['id'],
            (AscSectionGEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'schoolAttackedDuringYear': item.schoolAttackedDuringYear,
                  'noOfAttacks': item.noOfAttacks,
                  'victimOfAttack': item.victimOfAttack,
                  'incidentRegisteredWithPolice':
                      item.incidentRegisteredWithPolice,
                  'anyIncidenceOfCorporalPunishment':
                      item.anyIncidenceOfCorporalPunishment,
                  'noOfComplaints': item.noOfComplaints,
                  'corporalPunishmentReported': item.corporalPunishmentReported
                }),
        _ascSectionGEntityDeletionAdapter = DeletionAdapter(
            database,
            'AscSectionGEntity',
            ['id'],
            (AscSectionGEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'schoolAttackedDuringYear': item.schoolAttackedDuringYear,
                  'noOfAttacks': item.noOfAttacks,
                  'victimOfAttack': item.victimOfAttack,
                  'incidentRegisteredWithPolice':
                      item.incidentRegisteredWithPolice,
                  'anyIncidenceOfCorporalPunishment':
                      item.anyIncidenceOfCorporalPunishment,
                  'noOfComplaints': item.noOfComplaints,
                  'corporalPunishmentReported': item.corporalPunishmentReported
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionGEntity> _ascSectionGEntityInsertionAdapter;

  final UpdateAdapter<AscSectionGEntity> _ascSectionGEntityUpdateAdapter;

  final DeletionAdapter<AscSectionGEntity> _ascSectionGEntityDeletionAdapter;

  @override
  Future<List<AscSectionGEntity>> findAllAscSectionGList() async {
    return _queryAdapter.queryList('SELECT * FROM AscSectionGEntity',
        mapper: (Map<String, Object?> row) => AscSectionGEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            schoolAttackedDuringYear: row['schoolAttackedDuringYear'] as String,
            noOfAttacks: row['noOfAttacks'] as String,
            victimOfAttack: row['victimOfAttack'] as String,
            incidentRegisteredWithPolice:
                row['incidentRegisteredWithPolice'] as String,
            anyIncidenceOfCorporalPunishment:
                row['anyIncidenceOfCorporalPunishment'] as String,
            noOfComplaints: row['noOfComplaints'] as String,
            corporalPunishmentReported:
                row['corporalPunishmentReported'] as String));
  }

  @override
  Future<AscSectionGEntity?> findAscSectionGById(int id) async {
    return _queryAdapter.query('SELECT * FROM AscSectionGEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionGEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            schoolAttackedDuringYear: row['schoolAttackedDuringYear'] as String,
            noOfAttacks: row['noOfAttacks'] as String,
            victimOfAttack: row['victimOfAttack'] as String,
            incidentRegisteredWithPolice:
                row['incidentRegisteredWithPolice'] as String,
            anyIncidenceOfCorporalPunishment:
                row['anyIncidenceOfCorporalPunishment'] as String,
            noOfComplaints: row['noOfComplaints'] as String,
            corporalPunishmentReported:
                row['corporalPunishmentReported'] as String),
        arguments: [id]);
  }

  @override
  Future<AscSectionGEntity?> findAscSectionGByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM AscSectionGEntity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionGEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            schoolAttackedDuringYear: row['schoolAttackedDuringYear'] as String,
            noOfAttacks: row['noOfAttacks'] as String,
            victimOfAttack: row['victimOfAttack'] as String,
            incidentRegisteredWithPolice:
                row['incidentRegisteredWithPolice'] as String,
            anyIncidenceOfCorporalPunishment:
                row['anyIncidenceOfCorporalPunishment'] as String,
            noOfComplaints: row['noOfComplaints'] as String,
            corporalPunishmentReported:
                row['corporalPunishmentReported'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteAscSectionGById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM AscSectionGEntity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<void> clearAllData() async {
    await _queryAdapter.queryNoReturn('DELETE FROM AscSectionGEntity');
  }

  @override
  Future<int> insertAscSectionG(AscSectionGEntity sectionG) {
    return _ascSectionGEntityInsertionAdapter.insertAndReturnId(
        sectionG, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateAscSectionG(AscSectionGEntity sectionG) async {
    await _ascSectionGEntityUpdateAdapter.update(
        sectionG, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteAscSectionG(AscSectionGEntity sectionG) async {
    await _ascSectionGEntityDeletionAdapter.delete(sectionG);
  }
}

class _$SectionHDao extends SectionHDao {
  _$SectionHDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _sectionHEntityInsertionAdapter = InsertionAdapter(
            database,
            'SectionHEntity',
            (SectionHEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'governmentMaleTeachers': item.governmentMaleTeachers,
                  'governmentFemaleTeachers': item.governmentFemaleTeachers,
                  'nonGovernmentMaleTeachers': item.nonGovernmentMaleTeachers,
                  'nonGovernmentFemaleTeachers':
                      item.nonGovernmentFemaleTeachers,
                  'totalTeachers': item.totalTeachers,
                  'nonTeachingMaleStaff': item.nonTeachingMaleStaff,
                  'nonTeachingFemaleStaff': item.nonTeachingFemaleStaff,
                  'totalNonTeachingStaff': item.totalNonTeachingStaff
                }),
        _sectionHEntityUpdateAdapter = UpdateAdapter(
            database,
            'SectionHEntity',
            ['id'],
            (SectionHEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'governmentMaleTeachers': item.governmentMaleTeachers,
                  'governmentFemaleTeachers': item.governmentFemaleTeachers,
                  'nonGovernmentMaleTeachers': item.nonGovernmentMaleTeachers,
                  'nonGovernmentFemaleTeachers':
                      item.nonGovernmentFemaleTeachers,
                  'totalTeachers': item.totalTeachers,
                  'nonTeachingMaleStaff': item.nonTeachingMaleStaff,
                  'nonTeachingFemaleStaff': item.nonTeachingFemaleStaff,
                  'totalNonTeachingStaff': item.totalNonTeachingStaff
                }),
        _sectionHEntityDeletionAdapter = DeletionAdapter(
            database,
            'SectionHEntity',
            ['id'],
            (SectionHEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'governmentMaleTeachers': item.governmentMaleTeachers,
                  'governmentFemaleTeachers': item.governmentFemaleTeachers,
                  'nonGovernmentMaleTeachers': item.nonGovernmentMaleTeachers,
                  'nonGovernmentFemaleTeachers':
                      item.nonGovernmentFemaleTeachers,
                  'totalTeachers': item.totalTeachers,
                  'nonTeachingMaleStaff': item.nonTeachingMaleStaff,
                  'nonTeachingFemaleStaff': item.nonTeachingFemaleStaff,
                  'totalNonTeachingStaff': item.totalNonTeachingStaff
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SectionHEntity> _sectionHEntityInsertionAdapter;

  final UpdateAdapter<SectionHEntity> _sectionHEntityUpdateAdapter;

  final DeletionAdapter<SectionHEntity> _sectionHEntityDeletionAdapter;

  @override
  Future<List<SectionHEntity>> findAllSectionHList() async {
    return _queryAdapter.queryList('SELECT * FROM SectionHEntity',
        mapper: (Map<String, Object?> row) => SectionHEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            governmentMaleTeachers: row['governmentMaleTeachers'] as String,
            governmentFemaleTeachers: row['governmentFemaleTeachers'] as String,
            nonGovernmentMaleTeachers:
                row['nonGovernmentMaleTeachers'] as String,
            nonGovernmentFemaleTeachers:
                row['nonGovernmentFemaleTeachers'] as String,
            totalTeachers: row['totalTeachers'] as String,
            nonTeachingMaleStaff: row['nonTeachingMaleStaff'] as String,
            nonTeachingFemaleStaff: row['nonTeachingFemaleStaff'] as String,
            totalNonTeachingStaff: row['totalNonTeachingStaff'] as String));
  }

  @override
  Future<SectionHEntity?> findSectionHById(int id) async {
    return _queryAdapter.query('SELECT * FROM SectionHEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => SectionHEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            governmentMaleTeachers: row['governmentMaleTeachers'] as String,
            governmentFemaleTeachers: row['governmentFemaleTeachers'] as String,
            nonGovernmentMaleTeachers:
                row['nonGovernmentMaleTeachers'] as String,
            nonGovernmentFemaleTeachers:
                row['nonGovernmentFemaleTeachers'] as String,
            totalTeachers: row['totalTeachers'] as String,
            nonTeachingMaleStaff: row['nonTeachingMaleStaff'] as String,
            nonTeachingFemaleStaff: row['nonTeachingFemaleStaff'] as String,
            totalNonTeachingStaff: row['totalNonTeachingStaff'] as String),
        arguments: [id]);
  }

  @override
  Future<SectionHEntity?> findSectionHByASCId(int ascId) async {
    return _queryAdapter.query('SELECT * FROM SectionHEntity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => SectionHEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            governmentMaleTeachers: row['governmentMaleTeachers'] as String,
            governmentFemaleTeachers: row['governmentFemaleTeachers'] as String,
            nonGovernmentMaleTeachers:
                row['nonGovernmentMaleTeachers'] as String,
            nonGovernmentFemaleTeachers:
                row['nonGovernmentFemaleTeachers'] as String,
            totalTeachers: row['totalTeachers'] as String,
            nonTeachingMaleStaff: row['nonTeachingMaleStaff'] as String,
            nonTeachingFemaleStaff: row['nonTeachingFemaleStaff'] as String,
            totalNonTeachingStaff: row['totalNonTeachingStaff'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteSectionHById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM SectionHEntity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<void> clearAllData() async {
    await _queryAdapter.queryNoReturn('DELETE FROM SectionHEntity');
  }

  @override
  Future<int> insertSectionH(SectionHEntity sectionH) {
    return _sectionHEntityInsertionAdapter.insertAndReturnId(
        sectionH, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateSectionH(SectionHEntity sectionH) async {
    await _sectionHEntityUpdateAdapter.update(
        sectionH, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteSectionH(SectionHEntity sectionH) async {
    await _sectionHEntityDeletionAdapter.delete(sectionH);
  }
}

class _$AscSectionIDao extends AscSectionIDao {
  _$AscSectionIDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _ascSectionIEntityInsertionAdapter = InsertionAdapter(
            database,
            'asc_section_i_entity',
            (AscSectionIEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'name': item.name,
                  'cnic': item.cnic,
                  'phone': item.phone,
                  'email': item.email,
                  'gender': item.gender,
                  'designation': item.designation,
                  'designationOtherSpecify': item.designationOtherSpecify,
                  'date': item.date,
                  'dataEnumerator': item.dataEnumerator,
                  'isAddEnumerator': item.isAddEnumerator,
                  'dataEnumName': item.dataEnumName,
                  'dataEnumCnic': item.dataEnumCnic,
                  'dataEnumPhone': item.dataEnumPhone,
                  'remarks': item.remarks
                }),
        _ascSectionIEntityUpdateAdapter = UpdateAdapter(
            database,
            'asc_section_i_entity',
            ['id'],
            (AscSectionIEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'name': item.name,
                  'cnic': item.cnic,
                  'phone': item.phone,
                  'email': item.email,
                  'gender': item.gender,
                  'designation': item.designation,
                  'designationOtherSpecify': item.designationOtherSpecify,
                  'date': item.date,
                  'dataEnumerator': item.dataEnumerator,
                  'isAddEnumerator': item.isAddEnumerator,
                  'dataEnumName': item.dataEnumName,
                  'dataEnumCnic': item.dataEnumCnic,
                  'dataEnumPhone': item.dataEnumPhone,
                  'remarks': item.remarks
                }),
        _ascSectionIEntityDeletionAdapter = DeletionAdapter(
            database,
            'asc_section_i_entity',
            ['id'],
            (AscSectionIEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'name': item.name,
                  'cnic': item.cnic,
                  'phone': item.phone,
                  'email': item.email,
                  'gender': item.gender,
                  'designation': item.designation,
                  'designationOtherSpecify': item.designationOtherSpecify,
                  'date': item.date,
                  'dataEnumerator': item.dataEnumerator,
                  'isAddEnumerator': item.isAddEnumerator,
                  'dataEnumName': item.dataEnumName,
                  'dataEnumCnic': item.dataEnumCnic,
                  'dataEnumPhone': item.dataEnumPhone,
                  'remarks': item.remarks
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<AscSectionIEntity> _ascSectionIEntityInsertionAdapter;

  final UpdateAdapter<AscSectionIEntity> _ascSectionIEntityUpdateAdapter;

  final DeletionAdapter<AscSectionIEntity> _ascSectionIEntityDeletionAdapter;

  @override
  Future<List<AscSectionIEntity>> findAllAscSectionIList() async {
    return _queryAdapter.queryList('SELECT * FROM asc_section_i_entity',
        mapper: (Map<String, Object?> row) => AscSectionIEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            name: row['name'] as String,
            cnic: row['cnic'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            gender: row['gender'] as String,
            designation: row['designation'] as String,
            designationOtherSpecify: row['designationOtherSpecify'] as String,
            date: row['date'] as String,
            dataEnumerator: row['dataEnumerator'] as String,
            isAddEnumerator: row['isAddEnumerator'] as String,
            dataEnumName: row['dataEnumName'] as String,
            dataEnumCnic: row['dataEnumCnic'] as String,
            dataEnumPhone: row['dataEnumPhone'] as String,
            remarks: row['remarks'] as String));
  }

  @override
  Future<AscSectionIEntity?> findAscSectionIById(int id) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_i_entity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionIEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            name: row['name'] as String,
            cnic: row['cnic'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            gender: row['gender'] as String,
            designation: row['designation'] as String,
            designationOtherSpecify: row['designationOtherSpecify'] as String,
            date: row['date'] as String,
            dataEnumerator: row['dataEnumerator'] as String,
            isAddEnumerator: row['isAddEnumerator'] as String,
            dataEnumName: row['dataEnumName'] as String,
            dataEnumCnic: row['dataEnumCnic'] as String,
            dataEnumPhone: row['dataEnumPhone'] as String,
            remarks: row['remarks'] as String),
        arguments: [id]);
  }

  @override
  Future<AscSectionIEntity?> findAscSectionIByASCId(int ascId) async {
    return _queryAdapter.query(
        'SELECT * FROM asc_section_i_entity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => AscSectionIEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            name: row['name'] as String,
            cnic: row['cnic'] as String,
            phone: row['phone'] as String,
            email: row['email'] as String,
            gender: row['gender'] as String,
            designation: row['designation'] as String,
            designationOtherSpecify: row['designationOtherSpecify'] as String,
            date: row['date'] as String,
            dataEnumerator: row['dataEnumerator'] as String,
            isAddEnumerator: row['isAddEnumerator'] as String,
            dataEnumName: row['dataEnumName'] as String,
            dataEnumCnic: row['dataEnumCnic'] as String,
            dataEnumPhone: row['dataEnumPhone'] as String,
            remarks: row['remarks'] as String),
        arguments: [ascId]);
  }

  @override
  Future<void> deleteAscSectionIById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM asc_section_i_entity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<int> insertAscSectionI(AscSectionIEntity ascSectionI) {
    return _ascSectionIEntityInsertionAdapter.insertAndReturnId(
        ascSectionI, OnConflictStrategy.replace);
  }

  @override
  Future<void> updateAscSectionI(AscSectionIEntity ascSectionI) async {
    await _ascSectionIEntityUpdateAdapter.update(
        ascSectionI, OnConflictStrategy.replace);
  }

  @override
  Future<void> deleteAscSectionI(AscSectionIEntity ascSectionI) async {
    await _ascSectionIEntityDeletionAdapter.delete(ascSectionI);
  }
}

class _$MetadataDao extends MetadataDao {
  _$MetadataDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _metadataEntityInsertionAdapter = InsertionAdapter(
            database,
            'MetadataEntity',
            (MetadataEntity item) => <String, Object?>{
                  'id': item.id,
                  'parentId': item.parentId,
                  'name': item.name,
                  'type': item.type
                }),
        _metadataEntityDeletionAdapter = DeletionAdapter(
            database,
            'MetadataEntity',
            ['id'],
            (MetadataEntity item) => <String, Object?>{
                  'id': item.id,
                  'parentId': item.parentId,
                  'name': item.name,
                  'type': item.type
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<MetadataEntity> _metadataEntityInsertionAdapter;

  final DeletionAdapter<MetadataEntity> _metadataEntityDeletionAdapter;

  @override
  Future<List<MetadataEntity>> getAllMetadata(String type) async {
    return _queryAdapter.queryList(
        'SELECT * FROM MetadataEntity WHERE type = ?1',
        mapper: (Map<String, Object?> row) => MetadataEntity(
            id: row['id'] as String,
            parentId: row['parentId'] as String,
            name: row['name'] as String,
            type: row['type'] as String),
        arguments: [type]);
  }

  @override
  Future<MetadataEntity?> getMetadataById(
    String type,
    String id,
  ) async {
    return _queryAdapter.query(
        'SELECT * FROM MetadataEntity WHERE type = ?1 AND id = ?2',
        mapper: (Map<String, Object?> row) => MetadataEntity(
            id: row['id'] as String,
            parentId: row['parentId'] as String,
            name: row['name'] as String,
            type: row['type'] as String),
        arguments: [type, id]);
  }

  @override
  Future<List<MetadataEntity>> getAllMetadataByParentId(
    String type,
    String parentId,
  ) async {
    return _queryAdapter.queryList(
        'SELECT * FROM MetadataEntity WHERE type = ?1 AND parentId = ?2',
        mapper: (Map<String, Object?> row) => MetadataEntity(
            id: row['id'] as String,
            parentId: row['parentId'] as String,
            name: row['name'] as String,
            type: row['type'] as String),
        arguments: [type, parentId]);
  }

  @override
  Future<int?> deleteAllMetadata(String type) async {
    return _queryAdapter.query('DELETE FROM MetadataEntity WHERE type = ?1',
        mapper: (Map<String, Object?> row) => row.values.first as int,
        arguments: [type]);
  }

  @override
  Future<int> insertMetadata(MetadataEntity metadata) {
    return _metadataEntityInsertionAdapter.insertAndReturnId(
        metadata, OnConflictStrategy.replace);
  }

  @override
  Future<int> deleteMetadata(MetadataEntity metadata) {
    return _metadataEntityDeletionAdapter.deleteAndReturnChangedRows(metadata);
  }
}

class _$ImageDao extends ImageDao {
  _$ImageDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _imageEntityInsertionAdapter = InsertionAdapter(
            database,
            'ImageEntity',
            (ImageEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'imageId': item.imageId,
                  'path': item.path,
                  'imageData': item.imageData,
                  'createdBy': item.createdBy,
                  'name': item.name,
                  'mediaType': item.mediaType,
                  'createdAt': item.createdAt
                }),
        _imageEntityUpdateAdapter = UpdateAdapter(
            database,
            'ImageEntity',
            ['id'],
            (ImageEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'imageId': item.imageId,
                  'path': item.path,
                  'imageData': item.imageData,
                  'createdBy': item.createdBy,
                  'name': item.name,
                  'mediaType': item.mediaType,
                  'createdAt': item.createdAt
                }),
        _imageEntityDeletionAdapter = DeletionAdapter(
            database,
            'ImageEntity',
            ['id'],
            (ImageEntity item) => <String, Object?>{
                  'id': item.id,
                  'asc_id': item.ascId,
                  'imageId': item.imageId,
                  'path': item.path,
                  'imageData': item.imageData,
                  'createdBy': item.createdBy,
                  'name': item.name,
                  'mediaType': item.mediaType,
                  'createdAt': item.createdAt
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<ImageEntity> _imageEntityInsertionAdapter;

  final UpdateAdapter<ImageEntity> _imageEntityUpdateAdapter;

  final DeletionAdapter<ImageEntity> _imageEntityDeletionAdapter;

  @override
  Future<List<ImageEntity>> getAllImages() async {
    return _queryAdapter.queryList('SELECT * FROM ImageEntity',
        mapper: (Map<String, Object?> row) => ImageEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            imageId: row['imageId'] as String,
            path: row['path'] as String,
            imageData: row['imageData'] as String,
            createdBy: row['createdBy'] as String,
            name: row['name'] as String,
            mediaType: row['mediaType'] as String,
            createdAt: row['createdAt'] as String));
  }

  @override
  Future<ImageEntity?> getImageByPath(String path) async {
    return _queryAdapter.query(
        'SELECT * FROM ImageEntity WHERE path = ?1 LIMIT 1',
        mapper: (Map<String, Object?> row) => ImageEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            imageId: row['imageId'] as String,
            path: row['path'] as String,
            imageData: row['imageData'] as String,
            createdBy: row['createdBy'] as String,
            name: row['name'] as String,
            mediaType: row['mediaType'] as String,
            createdAt: row['createdAt'] as String),
        arguments: [path]);
  }

  @override
  Future<ImageEntity?> getImageByImageId(String imageId) async {
    return _queryAdapter.query(
        'SELECT * FROM ImageEntity WHERE imageId = ?1 LIMIT 1',
        mapper: (Map<String, Object?> row) => ImageEntity(
            id: row['id'] as int?,
            ascId: row['asc_id'] as int?,
            imageId: row['imageId'] as String,
            path: row['path'] as String,
            imageData: row['imageData'] as String,
            createdBy: row['createdBy'] as String,
            name: row['name'] as String,
            mediaType: row['mediaType'] as String,
            createdAt: row['createdAt'] as String),
        arguments: [imageId]);
  }

  @override
  Future<int?> deleteImageById(String imageId) async {
    return _queryAdapter.query('DELETE FROM ImageEntity WHERE imageId = ?1',
        mapper: (Map<String, Object?> row) => row.values.first as int,
        arguments: [imageId]);
  }

  @override
  Future<int?> deleteImageByASCId(int surveyId) async {
    return _queryAdapter.query('DELETE FROM ImageEntity WHERE asc_id = ?1',
        mapper: (Map<String, Object?> row) => row.values.first as int,
        arguments: [surveyId]);
  }

  @override
  Future<int> insertImage(ImageEntity image) {
    return _imageEntityInsertionAdapter.insertAndReturnId(
        image, OnConflictStrategy.replace);
  }

  @override
  Future<int> updateImage(ImageEntity image) {
    return _imageEntityUpdateAdapter.updateAndReturnChangedRows(
        image, OnConflictStrategy.replace);
  }

  @override
  Future<int> deleteImage(ImageEntity image) {
    return _imageEntityDeletionAdapter.deleteAndReturnChangedRows(image);
  }
}
