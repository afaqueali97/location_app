import 'package:rsu_mobile/local_db/entities/school/asc_entity.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_d_model.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_e_model.dart';
import 'package:rsu_mobile/models/asc_form/asc_section_i_model.dart';

import 'asc_form/asc_section_a_model.dart';
import 'asc_form/asc_section_b_model.dart';

import 'asc_form/asc_section_f_model.dart';
import 'asc_form/asc_section_g_model.dart';
import 'asc_form/asc_section_h_model.dart';

import 'asc_form/asc_section_c_model.dart';
class ASCModel {
  int? id;
  bool isSynced = false;
  int currentSectionId = 0;
  AscSectionAModel ascSectionA = AscSectionAModel();
  AscSectionBModel ascSectionB = AscSectionBModel();
  AscSectionCModel sectionCModel = AscSectionCModel();
  AscSectionGModel ascSectionG = AscSectionGModel();
  AscSectionDModel ascSectionDModel = AscSectionDModel();
  AscSectionEModel ascSectionEModel = AscSectionEModel();
  AscSectionFModel ascSectionF = AscSectionFModel();
  SectionHModel sectionHModel = SectionHModel();
  AscSectionIModel ascSectionI = AscSectionIModel();

  ASCModel({this.id});

  set saveASCIdToAllNestedModels(int ascId) {
    id = ascId;
    ascSectionA.ascId = ascId;
    ascSectionB.ascId = ascId;
    sectionCModel.ascId = ascId;
    ascSectionG.ascId = ascId;
    sectionHModel.ascId = ascId;
    ascSectionI.ascId = ascId;
    ascSectionDModel.ascId = ascId;
    ascSectionEModel.ascId = ascId;
    ascSectionF.ascId = ascId;
  }


  Map<String, dynamic> toJson() => {
    'current_section_id': currentSectionId,
    'id': id,
    'asc_section_a': ascSectionA.toJson(),
    'asc_section_b': ascSectionB.toJson(),
    'asc_section_c':sectionCModel.toJson(),
    'asc_section_i': ascSectionI.toJson(),
  };

  ASCModel.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        currentSectionId = json['current_section_id'] ?? 0,
        ascSectionA = AscSectionAModel.fromJson(json['asc_section_a'] ?? {}),
        ascSectionB = AscSectionBModel.fromJson(json['asc_section_b'] ?? {}),
        sectionCModel = AscSectionCModel.fromJson(json['asc_section_c'] ?? {}),
        ascSectionF = AscSectionFModel.fromJson(json['asc_section_f'] ?? {}),
        ascSectionG = AscSectionGModel.fromJson(json['asc_section_g'] ?? {}),
        ascSectionI = AscSectionIModel.fromJson(json['asc_section_i'] ?? {}),
        sectionHModel = SectionHModel.fromJson(json['section_h'] ?? {});


  ASCModel.fromEntity(ASCEntity entity) : id = entity.id, currentSectionId = entity.currentSectionId;

  ASCEntity toEntity() {
    return ASCEntity(id, currentSectionId);
  }
}