/// Created By: Amjad Jamali Created on 13-Aug-2025
import 'package:floor/floor.dart';
import '../../entities/wash/wash_water_entity.dart';

@dao
abstract class WashWaterDao {
  @Query('SELECT * FROM WashWaterEntity WHERE wash_id = :washId')
  Future<WashWaterEntity?> findWashWaterByWashId(int washId);

  @insert
  Future<int> insertWashWater(WashWaterEntity washWater);

  @update
  Future<void> updateWashWater(WashWaterEntity washWater);
}
