import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'asc_section_f_entity',
    foreignKeys: [
      ForeignKey(
        childColumns: ['asc_id'],
        parentColumns: ['id'],
        entity: ASCEntity,
        onDelete: ForeignKeyAction.cascade,
      )
    ],
    indices: [Index(value: ['asc_id'], unique: true)]
)
class AscSectionFEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;
  final String costCenter;
  final String isSMCReceived ;
  final String totalSMCFundPrice ;
  final String infrastructurePrice ;
  final String learningMTPrice ;
  final String cleanEnvironment ;
  final String totalUtilized ;

  AscSectionFEntity({
    this.id,
    this.ascId,
    required this.costCenter,
    required this.isSMCReceived,
    required this.totalSMCFundPrice,
    required this.infrastructurePrice,
    required this.learningMTPrice,
    required this.cleanEnvironment,
    required this.totalUtilized,
  });
}