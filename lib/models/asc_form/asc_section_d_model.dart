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
  GradesModel totalSindhi = GradesModel();
  GradesModel muslimSindhi = GradesModel();
  GradesModel nonMuslimSindhi = GradesModel();
  GradesModel boysUrdu = GradesModel();
  GradesModel girlsUrdu = GradesModel();
  GradesModel totalUrdu = GradesModel();
  GradesModel muslimUrdu = GradesModel();
  GradesModel nonMuslimUrdu = GradesModel();
  GradesModel boysEnglish = GradesModel();
  GradesModel girlsEnglish = GradesModel();
  GradesModel totalEnglish = GradesModel();
  GradesModel muslimEnglish = GradesModel();
  GradesModel nonMuslimEnglish = GradesModel();
  GradesModel urduMotherTongue = GradesModel();
  GradesModel sindhiMotherTongue = GradesModel();

  GradesModel repeaterBoys = GradesModel();
  GradesModel repeaterGirls = GradesModel();

  String totalRepeaters = '';


}