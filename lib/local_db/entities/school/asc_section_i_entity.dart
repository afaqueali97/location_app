import 'package:floor/floor.dart';

import 'asc_entity.dart';

@Entity(
    tableName: 'asc_section_i_entity',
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
class AscSectionIEntity {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  @ColumnInfo(name: 'asc_id')
  final int? ascId;
  final String name;
  final String cnic;
  final String phone;
  final String email;
  final String gender;
  final String designation;
  final String designationOtherSpecify;
  final String date;
  final String dataEnumerator;
  final String isAddEnumerator;
  final String dataEnumName;
  final String dataEnumCnic;
  final String dataEnumPhone;
  final String remarks;

  AscSectionIEntity({
    this.id,
    this.ascId,
    required this.name,
    required this.cnic,
    required this.phone,
    required this.email,
    required this.gender,
    required this.designation,
    this.designationOtherSpecify = '',
    required this.date,
    required this.dataEnumerator,
    required this.isAddEnumerator,
    required this.dataEnumName,
    required this.dataEnumCnic,
    required this.dataEnumPhone,
    required this.remarks,

  });
}