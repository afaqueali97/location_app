import 'package:rsu_mobile/local_db/entities/school/asc_entity.dart';
import 'package:rsu_mobile/local_db/entities/school/asc_section_a_entity.dart';

import '../local_db/entities/school/asc_section_b_entity.dart';
import 'asc_form/asc_section_a_model.dart';
import 'asc_form/asc_section_b_model.dart';

import 'asc_form/asc_section_g_model.dart';
import 'asc_form/asc_section_h_model.dart';

class ASCModel {
  int? id;
  bool isSynced = false;
  int currentSectionId = 0;
  AscSectionAModel ascSectionA = AscSectionAModel();
  AscSectionBModel ascSectionB = AscSectionBModel();
  AscSectionGModel ascSectionG = AscSectionGModel();
  SectionHModel sectionHModel = SectionHModel();

  ASCModel({this.id});

  //TODO: Add more fields as per requirements
  set saveASCIdToAllNestedModels(int ascId) {
    id = ascId;
    ascSectionA.ascId = ascId;
    ascSectionB.ascId = ascId;
    ascSectionG.ascId = ascId;
    sectionHModel.ascId = ascId;
  }


  Map<String, dynamic> toJson() => {
    'current_section_id': currentSectionId,
    'id': id,
    'asc_section_a': ascSectionA.toJson(),
    'asc_section_b': ascSectionB.toJson()
  };

  ASCModel.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        currentSectionId = json['current_section_id'] ?? 0,
        ascSectionA = AscSectionAModel.fromJson(json['asc_section_a'] ?? {}),
        ascSectionB = AscSectionBModel.fromJson(json['asc_section_b'] ?? {}),
        ascSectionG = AscSectionGModel.fromJson(json['asc_section_g'] ?? {}),
        sectionHModel = SectionHModel.fromJson(json['section_h'] ?? {});


  factory ASCModel.fromEntity(ASCEntity entity) {
    return ASCModel(id: entity.id)..currentSectionId = entity.currentSectionId;
  }

  ASCEntity toEntity() {
    return ASCEntity(id, currentSectionId);
  }
}