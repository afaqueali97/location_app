

import 'package:rsu_mobile/local_db/paidar_database.dart';

class AppDBClient {

  static final AppDBClient _instance = AppDBClient._private();

  AppDBClient._private();

  factory AppDBClient()=>_instance;

  PaidarDatabase? _database;

  final String _databaseName = "PaidarOfflineDB";

  Future<PaidarDatabase> initializeDB() async {
    _database ??= await $FloorPaidarDatabase.databaseBuilder(_databaseName).build();
    return _database!;
  }
}