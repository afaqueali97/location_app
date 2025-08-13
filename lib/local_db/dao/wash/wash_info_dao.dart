
import 'package:floor/floor.dart';

import '../../entities/wash/wash_info_entity.dart';

@dao
abstract class WashInfoDao {
  @Query('SELECT * FROM WashInfoEntity')
  Future<List<WashInfoEntity>> findAllWashInfoList();

  @Query('SELECT * FROM WashInfoEntity WHERE id = :id')
  Future<WashInfoEntity?> findWashInfoById(int id);

  @Query('SELECT * FROM WashInfoEntity WHERE wash_id = :washId')
  Future<WashInfoEntity?> findWashInfoByWashId(int washId);

  @insert
  Future<int> insertWashInfo(WashInfoEntity washInfo);

  @update
  Future<void> updateWashInfo(WashInfoEntity washInfo);

  @delete
  Future<void> deleteWashInfo(WashInfoEntity washInfo);

  @Query('DELETE FROM WashInfoEntity WHERE id = :id')
  Future<void> deleteWashInfoById(int id);
}