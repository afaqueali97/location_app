

import 'package:rsu_mobile/local_db/rsu_database.dart';

class AppDBClient {

  static final AppDBClient _instance = AppDBClient._private();

  AppDBClient._private();

  factory AppDBClient()=>_instance;

  RSUDatabase? _database;

  final String _databaseName = "RSUOfflineDB";

  Future<RSUDatabase> initializeDB() async {
    _database ??= await $FloorRSUDatabase.databaseBuilder(_databaseName).build();
    return _database!;
  }
}