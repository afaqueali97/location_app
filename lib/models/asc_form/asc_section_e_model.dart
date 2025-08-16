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




}


class ReligionModel{
  String muslim = '0';
  String hindu = '0';
  String christian = '0';
  String sikh = '0';
  String other = '0';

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