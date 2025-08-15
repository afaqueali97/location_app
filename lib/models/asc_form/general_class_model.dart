import 'package:rsu_mobile/utils/string_utils.dart';

class GeneralClassModel {
  String ece = '';
  String kachi = '';
  String classOne = '';
  String classTwo = '';
  String classThree = '';
  String classFour = '';
  String classFive = '';
  String classSix = '';
  String classSeven = '';
  String classEight = '';
  String classNineArtsGeneral = '';
  String classNineComputer = '';
  String classNineBiology = '';
  String classNineOthers = '';
  String classTenArtsGeneral = '';
  String classTenComputer = '';
  String classTenBiology = '';
  String classTenOthers = '';
  String classElevenArtsGeneral = '';
  String classElevenComputer = '';
  String classElevenBiology = '';
  String classElevenOthers = '';
  String classTwelveArtsGeneral = '';
  String classTwelveComputer = '';
  String classTwelveBiology = '';
  String classTwelveOthers = '';


  int get total {
    return
      ece.toInt +
      kachi.toInt +
      classOne.toInt +
      classTwo.toInt +
      classThree.toInt +
      classFour.toInt +
      classFive.toInt +
      classSix.toInt +
      classSeven.toInt +
      classEight.toInt +
      classNineArtsGeneral.toInt +
      classNineComputer.toInt +
      classNineBiology.toInt +
      classNineOthers.toInt +
      classTenArtsGeneral.toInt +
      classTenComputer.toInt +
      classTenBiology.toInt +
      classTenOthers.toInt +
      classElevenArtsGeneral.toInt +
      classElevenComputer.toInt +
      classElevenBiology.toInt +
      classElevenOthers.toInt +
      classTwelveArtsGeneral.toInt +
      classTwelveComputer.toInt +
      classTwelveBiology.toInt +
      classTwelveOthers.toInt;
  }

}
