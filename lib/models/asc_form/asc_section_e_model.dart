import 'dart:convert';

import 'package:rsu_mobile/local_db/entities/school/asc_section_e_entity.dart';
import 'package:rsu_mobile/models/asc_form/grades_model.dart';
import 'package:rsu_mobile/utils/string_utils.dart';

class AscSectionEModel {

  int? ascId;
  int? id;

  String isMinorityStudentsEnrolled = '';
  ReligionModel minorityBoysEnrolled  = ReligionModel();
  ReligionModel minorityGirlsEnrolled  = ReligionModel();

  String hasStudentsWithRefugee = '';
  GradesModel studentsWithRefugee  = GradesModel();

  String hasStudentWithSeeingDifficulty = '';
  GradesModel studentsWithSeeingDifficultySome  = GradesModel(); // Some Difficulty
  GradesModel studentsWithSeeingDifficultyLot  = GradesModel(); // Lot of Difficulty
  GradesModel studentsWithSeeingDifficultyAll  = GradesModel(); // Can not do at all

  String hasStudentsWithHearingDifficulty = '';
  GradesModel studentsWithHearingDifficultySome = GradesModel(); // Some Difficulty
  GradesModel studentsWithHearingDifficultyLot = GradesModel(); // Lot of Difficulty
  GradesModel studentsWithHearingDifficultyAll = GradesModel(); // Can not do at all

  String hasStudentsWithWalkingDifficulty = '';
  GradesModel studentsWithWalkingDifficultySome = GradesModel(); // Some Difficulty
  GradesModel studentsWithWalkingDifficultyLot = GradesModel(); // Lot of Difficulty
  GradesModel studentsWithWalkingDifficultyAll = GradesModel(); // Can not do at all

  String hasStudentsWithRememberingDifficulty = '';
  GradesModel studentsWithRememberingDifficultySome = GradesModel(); // Some Difficulty
  GradesModel studentsWithRememberingDifficultyLot = GradesModel(); // Lot of Difficulty
  GradesModel studentsWithRememberingDifficultyAll = GradesModel(); // Can not do at all

  String hasTeachersTrainedForSpecialChildren = '';

  String receivedSpecialChildrenLearningMaterial = '';
  String specialChildrenLearningMaterialSpecify = '';

  GradesModel studentsWithAgeThree = GradesModel();
  GradesModel studentsWithAgeFour = GradesModel();
  GradesModel studentsWithAgeFive = GradesModel();
  GradesModel studentsWithAgeSix = GradesModel();
  GradesModel studentsWithAgeSeven = GradesModel();
  GradesModel studentsWithAgeEight = GradesModel();
  GradesModel studentsWithAgeNine = GradesModel();
  GradesModel studentsWithAgeTen = GradesModel();
  GradesModel studentsWithAgeEleven = GradesModel();
  GradesModel studentsWithAgeTwelve = GradesModel();
  GradesModel studentsWithAgeThirteen = GradesModel();
  GradesModel studentsWithAgeFourteen = GradesModel();
  GradesModel studentsWithAgeFifteen = GradesModel();
  GradesModel studentsWithAgeSixteen = GradesModel();


  AscSectionEModel();

  /// Convert Model to Entity
  AscSectionEEntity toEntity() {
    AscSectionEEntity e = AscSectionEEntity(
      id: id,
      ascId: ascId,
      isMinorityStudentsEnrolled: isMinorityStudentsEnrolled,
      hasStudentsWithRefugee: hasStudentsWithRefugee,
      hasStudentWithSeeingDifficulty: hasStudentWithSeeingDifficulty,
      hasStudentsWithHearingDifficulty: hasStudentsWithHearingDifficulty,
      hasStudentsWithWalkingDifficulty: hasStudentsWithWalkingDifficulty,
      hasStudentsWithRememberingDifficulty: hasStudentsWithRememberingDifficulty,
      hasTeachersTrainedForSpecialChildren: hasTeachersTrainedForSpecialChildren,
      receivedSpecialChildrenLearningMaterial: receivedSpecialChildrenLearningMaterial,
      specialChildrenLearningMaterialSpecify: receivedSpecialChildrenLearningMaterial == "Yes" ? specialChildrenLearningMaterialSpecify : '',
      studentsWithAgeThree: jsonEncode(studentsWithAgeThree.toJson()),
      studentsWithAgeFour: jsonEncode(studentsWithAgeFour.toJson()),
      studentsWithAgeFive: jsonEncode(studentsWithAgeFive.toJson()),
      studentsWithAgeSix: jsonEncode(studentsWithAgeSix.toJson()),
      studentsWithAgeSeven: jsonEncode(studentsWithAgeSeven.toJson()),
      studentsWithAgeEight: jsonEncode(studentsWithAgeEight.toJson()),
      studentsWithAgeNine: jsonEncode(studentsWithAgeNine.toJson()),
      studentsWithAgeTen: jsonEncode(studentsWithAgeTen.toJson()),
      studentsWithAgeEleven: jsonEncode(studentsWithAgeEleven.toJson()),
      studentsWithAgeTwelve: jsonEncode(studentsWithAgeTwelve.toJson()),
      studentsWithAgeThirteen: jsonEncode(studentsWithAgeThirteen.toJson()),
      studentsWithAgeFourteen: jsonEncode(studentsWithAgeFourteen.toJson()),
      studentsWithAgeFifteen: jsonEncode(studentsWithAgeFifteen.toJson()),
      studentsWithAgeSixteen: jsonEncode(studentsWithAgeSixteen.toJson()),
    );
    if(isMinorityStudentsEnrolled == 'Yes'){
      e.minorityBoysEnrolled=  jsonEncode(minorityBoysEnrolled.toJson());
      e.minorityGirlsEnrolled= jsonEncode(minorityGirlsEnrolled.toJson());
    }
    if(hasStudentsWithRefugee == 'Yes'){
      e.studentsWithRefugee=  jsonEncode(studentsWithRefugee.toJson());
    }
    if(hasStudentWithSeeingDifficulty == 'Yes'){
      e.studentsWithSeeingDifficultySome=  jsonEncode(studentsWithSeeingDifficultySome.toJson());
      e.studentsWithSeeingDifficultyLot=  jsonEncode(studentsWithSeeingDifficultyLot.toJson());
      e.studentsWithSeeingDifficultyAll=  jsonEncode(studentsWithSeeingDifficultyAll.toJson());
    }
    if(hasStudentsWithHearingDifficulty == 'Yes'){
      e.studentsWithHearingDifficultySome=  jsonEncode(studentsWithHearingDifficultySome.toJson());
      e.studentsWithHearingDifficultyLot=  jsonEncode(studentsWithHearingDifficultyLot.toJson());
      e.studentsWithHearingDifficultyAll=  jsonEncode(studentsWithHearingDifficultyAll.toJson());
    }
    if(hasStudentsWithWalkingDifficulty == 'Yes'){
      e.studentsWithWalkingDifficultySome=  jsonEncode(studentsWithWalkingDifficultySome.toJson());
      e.studentsWithWalkingDifficultyLot=  jsonEncode(studentsWithWalkingDifficultyLot.toJson());
      e.studentsWithWalkingDifficultyAll=  jsonEncode(studentsWithWalkingDifficultyAll.toJson());
    }
    if(hasStudentsWithRememberingDifficulty == 'Yes'){
      e.studentsWithRememberingDifficultySome=  jsonEncode(studentsWithRememberingDifficultySome.toJson());
      e.studentsWithRememberingDifficultyLot=  jsonEncode(studentsWithRememberingDifficultyLot.toJson());
      e.studentsWithRememberingDifficultyAll=  jsonEncode(studentsWithRememberingDifficultyAll.toJson());
    }
    return e;
  }

  /// Convert Entity to Model
  AscSectionEModel.fromEntity(AscSectionEEntity entity)
      : id = entity.id,
        ascId = entity.ascId,
        isMinorityStudentsEnrolled = entity.isMinorityStudentsEnrolled,
        minorityBoysEnrolled = ReligionModel.fromJson(jsonDecode(entity.minorityBoysEnrolled) ?? {}),
        minorityGirlsEnrolled = ReligionModel.fromJson(jsonDecode(entity.minorityGirlsEnrolled) ?? {}),
        hasStudentsWithRefugee = entity.hasStudentsWithRefugee,
        studentsWithRefugee = GradesModel.fromJson(jsonDecode(entity.studentsWithRefugee) ?? {}),
        hasStudentWithSeeingDifficulty = entity.hasStudentWithSeeingDifficulty,
        studentsWithSeeingDifficultySome = GradesModel.fromJson(jsonDecode(entity.studentsWithSeeingDifficultySome) ?? {}),
        studentsWithSeeingDifficultyLot = GradesModel.fromJson(jsonDecode(entity.studentsWithSeeingDifficultyLot) ?? {}),
        studentsWithSeeingDifficultyAll = GradesModel.fromJson(jsonDecode(entity.studentsWithSeeingDifficultyAll) ?? {}),
        hasStudentsWithHearingDifficulty = entity.hasStudentsWithHearingDifficulty,
        studentsWithHearingDifficultySome = GradesModel.fromJson(jsonDecode(entity.studentsWithHearingDifficultySome) ?? {}),
        studentsWithHearingDifficultyLot = GradesModel.fromJson(jsonDecode(entity.studentsWithHearingDifficultyLot) ?? {}),
        studentsWithHearingDifficultyAll = GradesModel.fromJson(jsonDecode(entity.studentsWithHearingDifficultyAll) ?? {}),
        hasStudentsWithWalkingDifficulty = entity.hasStudentsWithWalkingDifficulty,
        studentsWithWalkingDifficultySome = GradesModel.fromJson(jsonDecode(entity.studentsWithWalkingDifficultySome) ?? {}),
        studentsWithWalkingDifficultyLot = GradesModel.fromJson(jsonDecode(entity.studentsWithWalkingDifficultyLot) ?? {}),
        studentsWithWalkingDifficultyAll = GradesModel.fromJson(jsonDecode(entity.studentsWithWalkingDifficultyAll) ?? {}),
        hasStudentsWithRememberingDifficulty = entity.hasStudentsWithRememberingDifficulty,
        studentsWithRememberingDifficultySome = GradesModel.fromJson(jsonDecode(entity.studentsWithRememberingDifficultySome) ?? {}),
        studentsWithRememberingDifficultyLot = GradesModel.fromJson(jsonDecode(entity.studentsWithRememberingDifficultyLot) ?? {}),
        studentsWithRememberingDifficultyAll = GradesModel.fromJson(jsonDecode(entity.studentsWithRememberingDifficultyAll) ?? {}),
        hasTeachersTrainedForSpecialChildren = entity.hasTeachersTrainedForSpecialChildren,
        receivedSpecialChildrenLearningMaterial = entity.receivedSpecialChildrenLearningMaterial,
        specialChildrenLearningMaterialSpecify = entity.specialChildrenLearningMaterialSpecify,
        studentsWithAgeThree = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeThree) ?? {}),
        studentsWithAgeFour = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeFour) ?? {}),
        studentsWithAgeFive = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeFive) ?? {}),
        studentsWithAgeSix = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeSix) ?? {}),
        studentsWithAgeSeven = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeSeven) ?? {}),
        studentsWithAgeEight = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeEight) ?? {}),
        studentsWithAgeNine = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeNine) ?? {}),
        studentsWithAgeTen = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeTen) ?? {}),
        studentsWithAgeEleven = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeEleven) ?? {}),
        studentsWithAgeTwelve = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeTwelve) ?? {}),
        studentsWithAgeThirteen = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeThirteen) ?? {}),
        studentsWithAgeFourteen = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeFourteen) ?? {}),
        studentsWithAgeFifteen = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeFifteen) ?? {}),
        studentsWithAgeSixteen = GradesModel.fromJson(jsonDecode(entity.studentsWithAgeSixteen) ?? {});

  bool get isEmpty => ascId == null;

  @override
  String toString() {
    return 'AscSectionEModel{ascId: $ascId, id: $id, isMinorityStudentsEnrolled: $isMinorityStudentsEnrolled, minorityBoysEnrolled: $minorityBoysEnrolled, minorityGirlsEnrolled: $minorityGirlsEnrolled, hasStudentsWithRefugee: $hasStudentsWithRefugee, studentsWithRefugee: $studentsWithRefugee, hasStudentWithSeeingDifficulty: $hasStudentWithSeeingDifficulty, studentsWithSeeingDifficultySome: $studentsWithSeeingDifficultySome, studentsWithSeeingDifficultyLot: $studentsWithSeeingDifficultyLot, studentsWithSeeingDifficultyAll: $studentsWithSeeingDifficultyAll, hasStudentsWithHearingDifficulty: $hasStudentsWithHearingDifficulty, studentsWithHearingDifficultySome: $studentsWithHearingDifficultySome, studentsWithHearingDifficultyLot: $studentsWithHearingDifficultyLot, studentsWithHearingDifficultyAll: $studentsWithHearingDifficultyAll, hasStudentsWithWalkingDifficulty: $hasStudentsWithWalkingDifficulty, studentsWithWalkingDifficultySome: $studentsWithWalkingDifficultySome, studentsWithWalkingDifficultyLot: $studentsWithWalkingDifficultyLot, studentsWithWalkingDifficultyAll: $studentsWithWalkingDifficultyAll, hasStudentsWithRememberingDifficulty: $hasStudentsWithRememberingDifficulty, studentsWithRememberingDifficultySome: $studentsWithRememberingDifficultySome, studentsWithRememberingDifficultyLot: $studentsWithRememberingDifficultyLot, studentsWithRememberingDifficultyAll: $studentsWithRememberingDifficultyAll, hasTeachersTrainedForSpecialChildren: $hasTeachersTrainedForSpecialChildren, receivedSpecialChildrenLearningMaterial: $receivedSpecialChildrenLearningMaterial, specialChildrenLearningMaterialSpecify: $specialChildrenLearningMaterialSpecify, studentsWithAgeThree: $studentsWithAgeThree, studentsWithAgeFour: $studentsWithAgeFour, studentsWithAgeFive: $studentsWithAgeFive, studentsWithAgeSix: $studentsWithAgeSix, studentsWithAgeSeven: $studentsWithAgeSeven, studentsWithAgeEight: $studentsWithAgeEight, studentsWithAgeNine: $studentsWithAgeNine, studentsWithAgeTen: $studentsWithAgeTen, studentsWithAgeEleven: $studentsWithAgeEleven, studentsWithAgeTwelve: $studentsWithAgeTwelve, studentsWithAgeThirteen: $studentsWithAgeThirteen, studentsWithAgeFourteen: $studentsWithAgeFourteen, studentsWithAgeFifteen: $studentsWithAgeFifteen, studentsWithAgeSixteen: $studentsWithAgeSixteen}';
  }


}


class ReligionModel{
  String muslim = '0';
  String hindu = '0';
  String christian = '0';
  String sikh = '0';
  String other = '0';

  ReligionModel();

  ReligionModel.fromJson(Map<String, dynamic> json)
      : muslim = json['muslim'] ?? '0',
        hindu = json['hindu'] ?? '0',
        christian = json['christian'] ?? '0',
        sikh = json['sikh'] ?? '0',
        other = json['other'] ?? '0';

  Map<String, String> toJson(){
    return {
      'muslim': muslim,
      'hindu': hindu,
      'christian': christian,
      'sikh': sikh,
      'other': other,
    };
  }


  void setValue(String fieldName, String value) {
    switch (fieldName) {
      case 'muslim': muslim = value; break;
      case 'hindu': hindu = value; break;
      case 'christian': christian = value; break;
      case 'sikh': sikh = value; break;
      case 'other': other = value; break;
    }
  }

  String getValue(String fieldName) {
    switch (fieldName) {
      case 'muslim': return muslim;
      case 'hindu': return hindu;
      case 'christian': return christian;
      case 'sikh': return sikh;
      case 'other': return other;
      case 'total': return total.toString();
    }
    return fieldName;
  }

  int get total {
    return muslim.toInt+hindu.toInt+christian.toInt+sikh.toInt+other.toInt;
  }


}