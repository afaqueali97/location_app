import 'package:floor/floor.dart';
import '../../entities/wash/wash_senitation_entity.dart';

@dao
abstract class WashSanitationDao {
  @Query('SELECT * FROM WashSanitationEntity WHERE wash_id = :washId')
  Future<WashSanitationEntity?> findWashSanitationByWashId(int washId);

  @insert
  Future<int> insertWashSanitation(WashSanitationEntity washSanitation);

  @update
  Future<void> updateWashSanitation(WashSanitationEntity washSanitation);
}
