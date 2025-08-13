/// Created By: Amjad Jamali Created on 13-Aug-2025

import 'package:floor/floor.dart';

@entity
class PersonEntity {

  @PrimaryKey(autoGenerate: true)
  final int? id;
  final String name;

  PersonEntity(this.id, this.name);
}