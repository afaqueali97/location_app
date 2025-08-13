// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paidar_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $PaidarDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $PaidarDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $PaidarDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<PaidarDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorPaidarDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $PaidarDatabaseBuilderContract databaseBuilder(String name) =>
      _$PaidarDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $PaidarDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$PaidarDatabaseBuilder(null);
}

class _$PaidarDatabaseBuilder implements $PaidarDatabaseBuilderContract {
  _$PaidarDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $PaidarDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $PaidarDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<PaidarDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$PaidarDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$PaidarDatabase extends PaidarDatabase {
  _$PaidarDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  PersonDao? _personDaoInstance;

  WashDao? _washDaoInstance;

  WashInfoDao? _washInfoDaoInstance;

  MetadataDao? _metadataDaoInstance;

  WashWaterDao? _washWaterDaoInstance;

  WashSanitationDao? _washSanitationDaoInstance;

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
            'CREATE TABLE IF NOT EXISTS `WashEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `currentSectionId` INTEGER NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `WashInfoEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `wash_id` INTEGER, `roleOfRespondent` TEXT NOT NULL, `district` TEXT NOT NULL, `districtId` TEXT NOT NULL, `taluka` TEXT NOT NULL, `talukaId` TEXT NOT NULL, `uc` TEXT NOT NULL, `ucId` TEXT NOT NULL, `deh` TEXT NOT NULL, `dehId` TEXT NOT NULL, `mission` TEXT NOT NULL, `village` TEXT NOT NULL, `villageId` TEXT NOT NULL, `timeOfInterview` TEXT NOT NULL, `respondentName` TEXT NOT NULL, `contactOfRespondent` TEXT NOT NULL, `cnicOfRespondent` TEXT NOT NULL, `otherRole` TEXT NOT NULL, FOREIGN KEY (`wash_id`) REFERENCES `WashEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `MetadataEntity` (`id` TEXT NOT NULL, `parentId` TEXT NOT NULL, `name` TEXT NOT NULL, `type` TEXT NOT NULL, PRIMARY KEY (`id`))');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `WashWaterEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `wash_id` INTEGER, `number` TEXT NOT NULL, `typeOfWaterSource` TEXT NOT NULL, `use` TEXT NOT NULL, `waterStatus` TEXT NOT NULL, `useForIrrigation` TEXT NOT NULL, `nonFunctional` TEXT NOT NULL, `waterUsedPerHour` TEXT NOT NULL, `reliabilityOfWaterSource` TEXT NOT NULL, `numberOfHHsServedByWaterSource` TEXT NOT NULL, `ownership` TEXT NOT NULL, `yearOfInstallation` TEXT NOT NULL, `accessibility` TEXT NOT NULL, `waterQualityMonitoring` TEXT NOT NULL, `waterQuality` TEXT NOT NULL, `operationAndMaintenance` TEXT NOT NULL, `numberOfPeople` TEXT NOT NULL, `rolesOfPeople` TEXT NOT NULL, `totalYearlyExpenditure` TEXT NOT NULL, `maintenanceFrequency` TEXT NOT NULL, `waterFees` TEXT NOT NULL, `waterAmount` TEXT NOT NULL, `waterPercentage` TEXT NOT NULL, `affectedPastFloods` TEXT NOT NULL, `otherSourceOfWater` TEXT NOT NULL, `otherSourceSpecify` TEXT NOT NULL, `otherSourceFunctionality` TEXT NOT NULL, `otherSourcePeople` TEXT NOT NULL, `pitsOfWater` TEXT NOT NULL, `waterborneDisease` TEXT NOT NULL, `disposalOfLatrine` TEXT NOT NULL, `septicTanks` TEXT NOT NULL, FOREIGN KEY (`wash_id`) REFERENCES `WashEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `WashSanitationEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `wash_id` INTEGER, `number` TEXT NOT NULL, `typeOfToiletFacility` TEXT NOT NULL, `waterStatus` TEXT NOT NULL, `nonFunctional` TEXT NOT NULL, `numberOfHHsServedByTheToiletFacility` TEXT NOT NULL, `ownership` TEXT NOT NULL, `yearOfConstruction` TEXT NOT NULL, `accessibility` TEXT NOT NULL, `culturalAndGenderAppropriateness` TEXT NOT NULL, `hasPitLatrinesOrSepticTanksBeenEmptied` TEXT NOT NULL, `pitOrSepticEmptyingInfo` TEXT NOT NULL, `emptiedToTreatmentPlant` TEXT NOT NULL, `buriedInCoveredPit` TEXT NOT NULL, `buriedInCoveredPitByHH` TEXT NOT NULL, `disposedInOpenOrUncoveredArea` TEXT NOT NULL, `other` TEXT NOT NULL, `toiletFacilityWasAffectedByTheFloods` TEXT NOT NULL, `functionalHandWashingAccess` TEXT NOT NULL, `soapAvailable` TEXT NOT NULL, FOREIGN KEY (`wash_id`) REFERENCES `WashEntity` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_WashInfoEntity_wash_id` ON `WashInfoEntity` (`wash_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_WashWaterEntity_wash_id` ON `WashWaterEntity` (`wash_id`)');
        await database.execute(
            'CREATE UNIQUE INDEX `index_WashSanitationEntity_wash_id` ON `WashSanitationEntity` (`wash_id`)');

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
  WashDao get washDao {
    return _washDaoInstance ??= _$WashDao(database, changeListener);
  }

  @override
  WashInfoDao get washInfoDao {
    return _washInfoDaoInstance ??= _$WashInfoDao(database, changeListener);
  }

  @override
  MetadataDao get metadataDao {
    return _metadataDaoInstance ??= _$MetadataDao(database, changeListener);
  }

  @override
  WashWaterDao get washWaterDao {
    return _washWaterDaoInstance ??= _$WashWaterDao(database, changeListener);
  }

  @override
  WashSanitationDao get washSanitationDao {
    return _washSanitationDaoInstance ??=
        _$WashSanitationDao(database, changeListener);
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

class _$WashDao extends WashDao {
  _$WashDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _washEntityInsertionAdapter = InsertionAdapter(
            database,
            'WashEntity',
            (WashEntity item) => <String, Object?>{
                  'id': item.id,
                  'currentSectionId': item.currentSectionId
                }),
        _washEntityUpdateAdapter = UpdateAdapter(
            database,
            'WashEntity',
            ['id'],
            (WashEntity item) => <String, Object?>{
                  'id': item.id,
                  'currentSectionId': item.currentSectionId
                }),
        _washEntityDeletionAdapter = DeletionAdapter(
            database,
            'WashEntity',
            ['id'],
            (WashEntity item) => <String, Object?>{
                  'id': item.id,
                  'currentSectionId': item.currentSectionId
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<WashEntity> _washEntityInsertionAdapter;

  final UpdateAdapter<WashEntity> _washEntityUpdateAdapter;

  final DeletionAdapter<WashEntity> _washEntityDeletionAdapter;

  @override
  Future<List<WashEntity>> findAllWashList() async {
    return _queryAdapter.queryList('SELECT * FROM WashEntity',
        mapper: (Map<String, Object?> row) =>
            WashEntity(row['id'] as int?, row['currentSectionId'] as int));
  }

  @override
  Future<WashEntity?> findWashById(int id) async {
    return _queryAdapter.query('SELECT * FROM WashEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) =>
            WashEntity(row['id'] as int?, row['currentSectionId'] as int),
        arguments: [id]);
  }

  @override
  Future<void> deleteWashById(int id) async {
    await _queryAdapter
        .queryNoReturn('DELETE FROM WashEntity WHERE id = ?1', arguments: [id]);
  }

  @override
  Future<void> clearAllData() async {
    await _queryAdapter.queryNoReturn('DELETE FROM WashEntity');
  }

  @override
  Future<int> insertWash(WashEntity survey) {
    return _washEntityInsertionAdapter.insertAndReturnId(
        survey, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateWash(WashEntity survey) async {
    await _washEntityUpdateAdapter.update(survey, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteWash(WashEntity survey) async {
    await _washEntityDeletionAdapter.delete(survey);
  }
}

class _$WashInfoDao extends WashInfoDao {
  _$WashInfoDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _washInfoEntityInsertionAdapter = InsertionAdapter(
            database,
            'WashInfoEntity',
            (WashInfoEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'roleOfRespondent': item.roleOfRespondent,
                  'district': item.district,
                  'districtId': item.districtId,
                  'taluka': item.taluka,
                  'talukaId': item.talukaId,
                  'uc': item.uc,
                  'ucId': item.ucId,
                  'deh': item.deh,
                  'dehId': item.dehId,
                  'mission': item.mission,
                  'village': item.village,
                  'villageId': item.villageId,
                  'timeOfInterview': item.timeOfInterview,
                  'respondentName': item.respondentName,
                  'contactOfRespondent': item.contactOfRespondent,
                  'cnicOfRespondent': item.cnicOfRespondent,
                  'otherRole': item.otherRole
                }),
        _washInfoEntityUpdateAdapter = UpdateAdapter(
            database,
            'WashInfoEntity',
            ['id'],
            (WashInfoEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'roleOfRespondent': item.roleOfRespondent,
                  'district': item.district,
                  'districtId': item.districtId,
                  'taluka': item.taluka,
                  'talukaId': item.talukaId,
                  'uc': item.uc,
                  'ucId': item.ucId,
                  'deh': item.deh,
                  'dehId': item.dehId,
                  'mission': item.mission,
                  'village': item.village,
                  'villageId': item.villageId,
                  'timeOfInterview': item.timeOfInterview,
                  'respondentName': item.respondentName,
                  'contactOfRespondent': item.contactOfRespondent,
                  'cnicOfRespondent': item.cnicOfRespondent,
                  'otherRole': item.otherRole
                }),
        _washInfoEntityDeletionAdapter = DeletionAdapter(
            database,
            'WashInfoEntity',
            ['id'],
            (WashInfoEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'roleOfRespondent': item.roleOfRespondent,
                  'district': item.district,
                  'districtId': item.districtId,
                  'taluka': item.taluka,
                  'talukaId': item.talukaId,
                  'uc': item.uc,
                  'ucId': item.ucId,
                  'deh': item.deh,
                  'dehId': item.dehId,
                  'mission': item.mission,
                  'village': item.village,
                  'villageId': item.villageId,
                  'timeOfInterview': item.timeOfInterview,
                  'respondentName': item.respondentName,
                  'contactOfRespondent': item.contactOfRespondent,
                  'cnicOfRespondent': item.cnicOfRespondent,
                  'otherRole': item.otherRole
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<WashInfoEntity> _washInfoEntityInsertionAdapter;

  final UpdateAdapter<WashInfoEntity> _washInfoEntityUpdateAdapter;

  final DeletionAdapter<WashInfoEntity> _washInfoEntityDeletionAdapter;

  @override
  Future<List<WashInfoEntity>> findAllWashInfoList() async {
    return _queryAdapter.queryList('SELECT * FROM WashInfoEntity',
        mapper: (Map<String, Object?> row) => WashInfoEntity(
            id: row['id'] as int?,
            washId: row['wash_id'] as int?,
            district: row['district'] as String,
            districtId: row['districtId'] as String,
            taluka: row['taluka'] as String,
            talukaId: row['talukaId'] as String,
            uc: row['uc'] as String,
            ucId: row['ucId'] as String,
            deh: row['deh'] as String,
            dehId: row['dehId'] as String,
            mission: row['mission'] as String,
            village: row['village'] as String,
            villageId: row['villageId'] as String,
            timeOfInterview: row['timeOfInterview'] as String,
            respondentName: row['respondentName'] as String,
            contactOfRespondent: row['contactOfRespondent'] as String,
            cnicOfRespondent: row['cnicOfRespondent'] as String,
            roleOfRespondent: row['roleOfRespondent'] as String,
            otherRole: row['otherRole'] as String));
  }

  @override
  Future<WashInfoEntity?> findWashInfoById(int id) async {
    return _queryAdapter.query('SELECT * FROM WashInfoEntity WHERE id = ?1',
        mapper: (Map<String, Object?> row) => WashInfoEntity(
            id: row['id'] as int?,
            washId: row['wash_id'] as int?,
            district: row['district'] as String,
            districtId: row['districtId'] as String,
            taluka: row['taluka'] as String,
            talukaId: row['talukaId'] as String,
            uc: row['uc'] as String,
            ucId: row['ucId'] as String,
            deh: row['deh'] as String,
            dehId: row['dehId'] as String,
            mission: row['mission'] as String,
            village: row['village'] as String,
            villageId: row['villageId'] as String,
            timeOfInterview: row['timeOfInterview'] as String,
            respondentName: row['respondentName'] as String,
            contactOfRespondent: row['contactOfRespondent'] as String,
            cnicOfRespondent: row['cnicOfRespondent'] as String,
            roleOfRespondent: row['roleOfRespondent'] as String,
            otherRole: row['otherRole'] as String),
        arguments: [id]);
  }

  @override
  Future<WashInfoEntity?> findWashInfoByWashId(int washId) async {
    return _queryAdapter.query(
        'SELECT * FROM WashInfoEntity WHERE wash_id = ?1',
        mapper: (Map<String, Object?> row) => WashInfoEntity(
            id: row['id'] as int?,
            washId: row['wash_id'] as int?,
            district: row['district'] as String,
            districtId: row['districtId'] as String,
            taluka: row['taluka'] as String,
            talukaId: row['talukaId'] as String,
            uc: row['uc'] as String,
            ucId: row['ucId'] as String,
            deh: row['deh'] as String,
            dehId: row['dehId'] as String,
            mission: row['mission'] as String,
            village: row['village'] as String,
            villageId: row['villageId'] as String,
            timeOfInterview: row['timeOfInterview'] as String,
            respondentName: row['respondentName'] as String,
            contactOfRespondent: row['contactOfRespondent'] as String,
            cnicOfRespondent: row['cnicOfRespondent'] as String,
            roleOfRespondent: row['roleOfRespondent'] as String,
            otherRole: row['otherRole'] as String),
        arguments: [washId]);
  }

  @override
  Future<void> deleteWashInfoById(int id) async {
    await _queryAdapter.queryNoReturn(
        'DELETE FROM WashInfoEntity WHERE id = ?1',
        arguments: [id]);
  }

  @override
  Future<int> insertWashInfo(WashInfoEntity washInfo) {
    return _washInfoEntityInsertionAdapter.insertAndReturnId(
        washInfo, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateWashInfo(WashInfoEntity washInfo) async {
    await _washInfoEntityUpdateAdapter.update(
        washInfo, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteWashInfo(WashInfoEntity washInfo) async {
    await _washInfoEntityDeletionAdapter.delete(washInfo);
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

class _$WashWaterDao extends WashWaterDao {
  _$WashWaterDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _washWaterEntityInsertionAdapter = InsertionAdapter(
            database,
            'WashWaterEntity',
            (WashWaterEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'number': item.number,
                  'typeOfWaterSource': item.typeOfWaterSource,
                  'use': item.use,
                  'waterStatus': item.waterStatus,
                  'useForIrrigation': item.useForIrrigation,
                  'nonFunctional': item.nonFunctional,
                  'waterUsedPerHour': item.waterUsedPerHour,
                  'reliabilityOfWaterSource': item.reliabilityOfWaterSource,
                  'numberOfHHsServedByWaterSource':
                      item.numberOfHHsServedByWaterSource,
                  'ownership': item.ownership,
                  'yearOfInstallation': item.yearOfInstallation,
                  'accessibility': item.accessibility,
                  'waterQualityMonitoring': item.waterQualityMonitoring,
                  'waterQuality': item.waterQuality,
                  'operationAndMaintenance': item.operationAndMaintenance,
                  'numberOfPeople': item.numberOfPeople,
                  'rolesOfPeople': item.rolesOfPeople,
                  'totalYearlyExpenditure': item.totalYearlyExpenditure,
                  'maintenanceFrequency': item.maintenanceFrequency,
                  'waterFees': item.waterFees,
                  'waterAmount': item.waterAmount,
                  'waterPercentage': item.waterPercentage,
                  'affectedPastFloods': item.affectedPastFloods,
                  'otherSourceOfWater': item.otherSourceOfWater,
                  'otherSourceSpecify': item.otherSourceSpecify,
                  'otherSourceFunctionality': item.otherSourceFunctionality,
                  'otherSourcePeople': item.otherSourcePeople,
                  'pitsOfWater': item.pitsOfWater,
                  'waterborneDisease': item.waterborneDisease,
                  'disposalOfLatrine': item.disposalOfLatrine,
                  'septicTanks': item.septicTanks
                }),
        _washWaterEntityUpdateAdapter = UpdateAdapter(
            database,
            'WashWaterEntity',
            ['id'],
            (WashWaterEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'number': item.number,
                  'typeOfWaterSource': item.typeOfWaterSource,
                  'use': item.use,
                  'waterStatus': item.waterStatus,
                  'useForIrrigation': item.useForIrrigation,
                  'nonFunctional': item.nonFunctional,
                  'waterUsedPerHour': item.waterUsedPerHour,
                  'reliabilityOfWaterSource': item.reliabilityOfWaterSource,
                  'numberOfHHsServedByWaterSource':
                      item.numberOfHHsServedByWaterSource,
                  'ownership': item.ownership,
                  'yearOfInstallation': item.yearOfInstallation,
                  'accessibility': item.accessibility,
                  'waterQualityMonitoring': item.waterQualityMonitoring,
                  'waterQuality': item.waterQuality,
                  'operationAndMaintenance': item.operationAndMaintenance,
                  'numberOfPeople': item.numberOfPeople,
                  'rolesOfPeople': item.rolesOfPeople,
                  'totalYearlyExpenditure': item.totalYearlyExpenditure,
                  'maintenanceFrequency': item.maintenanceFrequency,
                  'waterFees': item.waterFees,
                  'waterAmount': item.waterAmount,
                  'waterPercentage': item.waterPercentage,
                  'affectedPastFloods': item.affectedPastFloods,
                  'otherSourceOfWater': item.otherSourceOfWater,
                  'otherSourceSpecify': item.otherSourceSpecify,
                  'otherSourceFunctionality': item.otherSourceFunctionality,
                  'otherSourcePeople': item.otherSourcePeople,
                  'pitsOfWater': item.pitsOfWater,
                  'waterborneDisease': item.waterborneDisease,
                  'disposalOfLatrine': item.disposalOfLatrine,
                  'septicTanks': item.septicTanks
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<WashWaterEntity> _washWaterEntityInsertionAdapter;

  final UpdateAdapter<WashWaterEntity> _washWaterEntityUpdateAdapter;

  @override
  Future<WashWaterEntity?> findWashWaterByWashId(int washId) async {
    return _queryAdapter.query(
        'SELECT * FROM WashWaterEntity WHERE wash_id = ?1',
        mapper: (Map<String, Object?> row) => WashWaterEntity(
            id: row['id'] as int?,
            washId: row['wash_id'] as int?,
            number: row['number'] as String,
            typeOfWaterSource: row['typeOfWaterSource'] as String,
            use: row['use'] as String,
            waterStatus: row['waterStatus'] as String,
            useForIrrigation: row['useForIrrigation'] as String,
            nonFunctional: row['nonFunctional'] as String,
            waterUsedPerHour: row['waterUsedPerHour'] as String,
            reliabilityOfWaterSource: row['reliabilityOfWaterSource'] as String,
            numberOfHHsServedByWaterSource:
                row['numberOfHHsServedByWaterSource'] as String,
            ownership: row['ownership'] as String,
            yearOfInstallation: row['yearOfInstallation'] as String,
            accessibility: row['accessibility'] as String,
            waterQualityMonitoring: row['waterQualityMonitoring'] as String,
            waterQuality: row['waterQuality'] as String,
            operationAndMaintenance: row['operationAndMaintenance'] as String,
            numberOfPeople: row['numberOfPeople'] as String,
            rolesOfPeople: row['rolesOfPeople'] as String,
            totalYearlyExpenditure: row['totalYearlyExpenditure'] as String,
            maintenanceFrequency: row['maintenanceFrequency'] as String,
            waterFees: row['waterFees'] as String,
            waterAmount: row['waterAmount'] as String,
            waterPercentage: row['waterPercentage'] as String,
            affectedPastFloods: row['affectedPastFloods'] as String,
            otherSourceOfWater: row['otherSourceOfWater'] as String,
            otherSourceSpecify: row['otherSourceSpecify'] as String,
            otherSourceFunctionality: row['otherSourceFunctionality'] as String,
            otherSourcePeople: row['otherSourcePeople'] as String,
            pitsOfWater: row['pitsOfWater'] as String,
            waterborneDisease: row['waterborneDisease'] as String,
            disposalOfLatrine: row['disposalOfLatrine'] as String,
            septicTanks: row['septicTanks'] as String),
        arguments: [washId]);
  }

  @override
  Future<int> insertWashWater(WashWaterEntity washWater) {
    return _washWaterEntityInsertionAdapter.insertAndReturnId(
        washWater, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateWashWater(WashWaterEntity washWater) async {
    await _washWaterEntityUpdateAdapter.update(
        washWater, OnConflictStrategy.abort);
  }
}

class _$WashSanitationDao extends WashSanitationDao {
  _$WashSanitationDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _washSanitationEntityInsertionAdapter = InsertionAdapter(
            database,
            'WashSanitationEntity',
            (WashSanitationEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'number': item.number,
                  'typeOfToiletFacility': item.typeOfToiletFacility,
                  'waterStatus': item.waterStatus,
                  'nonFunctional': item.nonFunctional,
                  'numberOfHHsServedByTheToiletFacility':
                      item.numberOfHHsServedByTheToiletFacility,
                  'ownership': item.ownership,
                  'yearOfConstruction': item.yearOfConstruction,
                  'accessibility': item.accessibility,
                  'culturalAndGenderAppropriateness':
                      item.culturalAndGenderAppropriateness,
                  'hasPitLatrinesOrSepticTanksBeenEmptied':
                      item.hasPitLatrinesOrSepticTanksBeenEmptied,
                  'pitOrSepticEmptyingInfo': item.pitOrSepticEmptyingInfo,
                  'emptiedToTreatmentPlant': item.emptiedToTreatmentPlant,
                  'buriedInCoveredPit': item.buriedInCoveredPit,
                  'buriedInCoveredPitByHH': item.buriedInCoveredPitByHH,
                  'disposedInOpenOrUncoveredArea':
                      item.disposedInOpenOrUncoveredArea,
                  'other': item.other,
                  'toiletFacilityWasAffectedByTheFloods':
                      item.toiletFacilityWasAffectedByTheFloods,
                  'functionalHandWashingAccess':
                      item.functionalHandWashingAccess,
                  'soapAvailable': item.soapAvailable
                }),
        _washSanitationEntityUpdateAdapter = UpdateAdapter(
            database,
            'WashSanitationEntity',
            ['id'],
            (WashSanitationEntity item) => <String, Object?>{
                  'id': item.id,
                  'wash_id': item.washId,
                  'number': item.number,
                  'typeOfToiletFacility': item.typeOfToiletFacility,
                  'waterStatus': item.waterStatus,
                  'nonFunctional': item.nonFunctional,
                  'numberOfHHsServedByTheToiletFacility':
                      item.numberOfHHsServedByTheToiletFacility,
                  'ownership': item.ownership,
                  'yearOfConstruction': item.yearOfConstruction,
                  'accessibility': item.accessibility,
                  'culturalAndGenderAppropriateness':
                      item.culturalAndGenderAppropriateness,
                  'hasPitLatrinesOrSepticTanksBeenEmptied':
                      item.hasPitLatrinesOrSepticTanksBeenEmptied,
                  'pitOrSepticEmptyingInfo': item.pitOrSepticEmptyingInfo,
                  'emptiedToTreatmentPlant': item.emptiedToTreatmentPlant,
                  'buriedInCoveredPit': item.buriedInCoveredPit,
                  'buriedInCoveredPitByHH': item.buriedInCoveredPitByHH,
                  'disposedInOpenOrUncoveredArea':
                      item.disposedInOpenOrUncoveredArea,
                  'other': item.other,
                  'toiletFacilityWasAffectedByTheFloods':
                      item.toiletFacilityWasAffectedByTheFloods,
                  'functionalHandWashingAccess':
                      item.functionalHandWashingAccess,
                  'soapAvailable': item.soapAvailable
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<WashSanitationEntity>
      _washSanitationEntityInsertionAdapter;

  final UpdateAdapter<WashSanitationEntity> _washSanitationEntityUpdateAdapter;

  @override
  Future<WashSanitationEntity?> findWashSanitationByWashId(int washId) async {
    return _queryAdapter.query(
        'SELECT * FROM WashSanitationEntity WHERE wash_id = ?1',
        mapper: (Map<String, Object?> row) => WashSanitationEntity(
            id: row['id'] as int?,
            washId: row['wash_id'] as int?,
            number: row['number'] as String,
            typeOfToiletFacility: row['typeOfToiletFacility'] as String,
            waterStatus: row['waterStatus'] as String,
            nonFunctional: row['nonFunctional'] as String,
            numberOfHHsServedByTheToiletFacility:
                row['numberOfHHsServedByTheToiletFacility'] as String,
            ownership: row['ownership'] as String,
            yearOfConstruction: row['yearOfConstruction'] as String,
            accessibility: row['accessibility'] as String,
            culturalAndGenderAppropriateness:
                row['culturalAndGenderAppropriateness'] as String,
            hasPitLatrinesOrSepticTanksBeenEmptied:
                row['hasPitLatrinesOrSepticTanksBeenEmptied'] as String,
            pitOrSepticEmptyingInfo: row['pitOrSepticEmptyingInfo'] as String,
            emptiedToTreatmentPlant: row['emptiedToTreatmentPlant'] as String,
            buriedInCoveredPit: row['buriedInCoveredPit'] as String,
            buriedInCoveredPitByHH: row['buriedInCoveredPitByHH'] as String,
            disposedInOpenOrUncoveredArea:
                row['disposedInOpenOrUncoveredArea'] as String,
            other: row['other'] as String,
            toiletFacilityWasAffectedByTheFloods:
                row['toiletFacilityWasAffectedByTheFloods'] as String,
            functionalHandWashingAccess:
                row['functionalHandWashingAccess'] as String,
            soapAvailable: row['soapAvailable'] as String),
        arguments: [washId]);
  }

  @override
  Future<int> insertWashSanitation(WashSanitationEntity washSanitation) {
    return _washSanitationEntityInsertionAdapter.insertAndReturnId(
        washSanitation, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateWashSanitation(WashSanitationEntity washSanitation) async {
    await _washSanitationEntityUpdateAdapter.update(
        washSanitation, OnConflictStrategy.abort);
  }
}
