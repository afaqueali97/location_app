import 'dart:convert';

import 'package:rsu_mobile/local_db/entities/school/asc_section_d_entity.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';

class AscSectionDModel {

  int? ascId;
  int? id;

  String studentsWithBirthCertificate = '';
  String studentsWithBForm = '';

  String classOneWithEceLastYear = '';
  String classOneWithKachiLastYear = '';

  String sindhiMediumEnrollment = '';
  String urduMediumEnrollment = '';
  String englishMediumEnrollment = '';

  GradesModel boysSindhi  = GradesModel();
  GradesModel girlsSindhi = GradesModel();
  GradesModel totalSindhi = GradesModel()..readOnly = true;
  GradesModel muslimSindhi = GradesModel();
  GradesModel nonMuslimSindhi = GradesModel();
  GradesModel boysUrdu = GradesModel();
  GradesModel girlsUrdu = GradesModel();
  GradesModel totalUrdu = GradesModel()..readOnly = true;
  GradesModel muslimUrdu = GradesModel();
  GradesModel nonMuslimUrdu = GradesModel();
  GradesModel boysEnglish = GradesModel();
  GradesModel girlsEnglish = GradesModel();
  GradesModel totalEnglish = GradesModel()..readOnly = true;
  GradesModel muslimEnglish = GradesModel();
  GradesModel nonMuslimEnglish = GradesModel();
  GradesModel urduMotherTongue = GradesModel();
  GradesModel sindhiMotherTongue = GradesModel();

  GradesModel repeaterBoys = GradesModel();
  GradesModel repeaterGirls = GradesModel();

  String totalRepeaters = '';


  AscSectionDModel();

  /// Convert to Entity
  AscSectionDEntity toEntity() {
    return AscSectionDEntity(
      id: id,
      ascId:ascId,
      studentsWithBirthCertificate: studentsWithBirthCertificate,
      studentsWithBForm: studentsWithBForm,
      classOneWithEceLastYear: classOneWithEceLastYear,
      classOneWithKachiLastYear: classOneWithKachiLastYear,
      sindhiMediumEnrollment: sindhiMediumEnrollment,
      urduMediumEnrollment: urduMediumEnrollment,
      englishMediumEnrollment: englishMediumEnrollment,
      boysSindhi: jsonEncode(boysSindhi.toJson()),
      girlsSindhi: jsonEncode(girlsSindhi.toJson()),
      totalSindhi: jsonEncode(totalSindhi.toJson()),
      muslimSindhi: jsonEncode(muslimSindhi.toJson()),
      nonMuslimSindhi: jsonEncode(nonMuslimSindhi.toJson()),
      boysUrdu: jsonEncode(boysUrdu.toJson()),
      girlsUrdu: jsonEncode(girlsUrdu.toJson()),
      totalUrdu: jsonEncode(totalUrdu.toJson()),
      muslimUrdu: jsonEncode(muslimUrdu.toJson()),
      nonMuslimUrdu: jsonEncode(nonMuslimUrdu.toJson()),
      boysEnglish: jsonEncode(boysEnglish.toJson()),
      girlsEnglish: jsonEncode(girlsEnglish.toJson()),
      totalEnglish: jsonEncode(totalEnglish.toJson()),
      muslimEnglish: jsonEncode(muslimEnglish.toJson()),
      nonMuslimEnglish: jsonEncode(nonMuslimEnglish.toJson()),
      urduMotherTongue: jsonEncode(urduMotherTongue.toJson()),
      sindhiMotherTongue: jsonEncode(sindhiMotherTongue.toJson()),
      repeaterBoys: jsonEncode(repeaterBoys.toJson()),
      repeaterGirls: jsonEncode(repeaterGirls.toJson()),
      totalRepeaters: totalRepeaters,
    );
  }

  /// Convert back to Model
  AscSectionDModel.fromEntity(AscSectionDEntity entity)
      : id = entity.id,
        ascId = entity.ascId,
        studentsWithBirthCertificate = entity.studentsWithBirthCertificate,
        studentsWithBForm = entity.studentsWithBForm,
        classOneWithEceLastYear = entity.classOneWithEceLastYear,
        classOneWithKachiLastYear = entity.classOneWithKachiLastYear,
        sindhiMediumEnrollment = entity.sindhiMediumEnrollment,
        urduMediumEnrollment = entity.urduMediumEnrollment,
        englishMediumEnrollment = entity.englishMediumEnrollment,
        boysSindhi = GradesModel.fromJson(jsonDecode(entity.boysSindhi)??{}),
        girlsSindhi = GradesModel.fromJson(jsonDecode(entity.girlsSindhi)??{}),
        totalSindhi = GradesModel.fromJson(jsonDecode(entity.totalSindhi)??{}),
        muslimSindhi = GradesModel.fromJson(jsonDecode(entity.muslimSindhi)??{}),
        nonMuslimSindhi = GradesModel.fromJson(jsonDecode(entity.nonMuslimSindhi)??{}),
        boysUrdu = GradesModel.fromJson(jsonDecode(entity.boysUrdu)??{}),
        girlsUrdu = GradesModel.fromJson(jsonDecode(entity.girlsUrdu)??{}),
        totalUrdu = GradesModel.fromJson(jsonDecode(entity.totalUrdu)??{}),
        muslimUrdu = GradesModel.fromJson(jsonDecode(entity.muslimUrdu)??{}),
        nonMuslimUrdu = GradesModel.fromJson(jsonDecode(entity.nonMuslimUrdu)??{}),
        boysEnglish = GradesModel.fromJson(jsonDecode(entity.boysEnglish)??{}),
        girlsEnglish = GradesModel.fromJson(jsonDecode(entity.girlsEnglish)??{}),
        totalEnglish = GradesModel.fromJson(jsonDecode(entity.totalEnglish)??{}),
        muslimEnglish = GradesModel.fromJson(jsonDecode(entity.muslimEnglish)??{}),
        nonMuslimEnglish = GradesModel.fromJson(jsonDecode(entity.nonMuslimEnglish)??{}),
        urduMotherTongue = GradesModel.fromJson(jsonDecode(entity.urduMotherTongue)??{}),
        sindhiMotherTongue = GradesModel.fromJson(jsonDecode(entity.sindhiMotherTongue)??{}),
        repeaterBoys = GradesModel.fromJson(jsonDecode(entity.repeaterBoys)??{}),
        repeaterGirls = GradesModel.fromJson(jsonDecode(entity.repeaterGirls)??{}),
        totalRepeaters = entity.totalRepeaters;


  bool get isEmpty => ascId == null;

  @override
  String toString() {
    return 'AscSectionDModel{ascId: $ascId, id: $id, studentsWithBirthCertificate: $studentsWithBirthCertificate, studentsWithBForm: $studentsWithBForm, classOneWithEceLastYear: $classOneWithEceLastYear, classOneWithKachiLastYear: $classOneWithKachiLastYear, sindhiMediumEnrollment: $sindhiMediumEnrollment, urduMediumEnrollment: $urduMediumEnrollment, englishMediumEnrollment: $englishMediumEnrollment, boysSindhi: $boysSindhi, girlsSindhi: $girlsSindhi, totalSindhi: $totalSindhi, muslimSindhi: $muslimSindhi, nonMuslimSindhi: $nonMuslimSindhi, boysUrdu: $boysUrdu, girlsUrdu: $girlsUrdu, totalUrdu: $totalUrdu, muslimUrdu: $muslimUrdu, nonMuslimUrdu: $nonMuslimUrdu, boysEnglish: $boysEnglish, girlsEnglish: $girlsEnglish, totalEnglish: $totalEnglish, muslimEnglish: $muslimEnglish, nonMuslimEnglish: $nonMuslimEnglish, urduMotherTongue: $urduMotherTongue, sindhiMotherTongue: $sindhiMotherTongue, repeaterBoys: $repeaterBoys, repeaterGirls: $repeaterGirls, totalRepeaters: $totalRepeaters}';
  }


}