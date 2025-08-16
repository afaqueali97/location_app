import 'package:rsu_mobile/utils/string_utils.dart';

class GradesModel {

  String ece = '0';
  String kachi = '0';
  String classOne = '0';
  String classTwo = '0';
  String classThree = '0';
  String classFour = '0';
  String classFive = '0';
  String classSix = '0';
  String classSeven = '0';
  String classEight = '0';
  String classNineArtsGeneral = '0';
  String classNineComputer = '0';
  String classNineBiology = '0';
  String classNineCommerce = '0';
  String classNineOthers = '0';
  String classTenArtsGeneral = '0';
  String classTenComputer = '0';
  String classTenBiology = '0';
  String classTenCommerce = '0';
  String classTenOthers = '0';
  String classElevenArtsGeneral = '0';
  String classElevenComputer = '0';
  String classElevenPreMedical = '0';
  String classElevenPreEngineering = '0';
  String classElevenCommerce = '0';
  String classElevenOthers = '0';
  String classTwelveArtsGeneral = '0';
  String classTwelveComputer = '0';
  String classTwelvePreMedical = '0';
  String classTwelvePreEngineering = '0';
  String classTwelveCommerce = '0';
  String classTwelveOthers = '0';

  void setValue(String fieldName, String value) {
    switch (fieldName) {
      case 'ece': ece = value; break;
      case 'kachi': kachi = value; break;
      case 'classOne': classOne = value; break;
      case 'classTwo': classTwo = value; break;
      case 'classThree': classThree = value; break;
      case 'classFour': classFour = value; break;
      case 'classFive': classFive = value; break;
      case 'classSix': classSix = value; break;
      case 'classSeven': classSeven = value; break;
      case 'classEight': classEight = value; break;
      case 'classNineArtsGeneral': classNineArtsGeneral = value; break;
      case 'classNineComputer': classNineComputer = value; break;
      case 'classNineBiology': classNineBiology = value; break;
      case 'classNineCommerce': classNineCommerce = value; break;
      case 'classNineOthers': classNineOthers = value; break;
      case 'classTenArtsGeneral': classTenArtsGeneral = value; break;
      case 'classTenComputer': classTenComputer = value; break;
      case 'classTenBiology': classTenBiology = value; break;
      case 'classTenCommerce': classTenCommerce = value; break;
      case 'classTenOthers': classTenOthers = value; break;
      case 'classElevenArtsGeneral': classElevenArtsGeneral = value; break;
      case 'classElevenComputer': classElevenComputer = value; break;
      case 'classElevenPreMedical': classElevenPreMedical = value; break;
      case 'classElevenPreEngineering': classElevenPreEngineering = value; break;
      case 'classElevenCommerce': classElevenCommerce = value; break;
      case 'classElevenOthers': classElevenOthers = value; break;
      case 'classTwelveArtsGeneral': classTwelveArtsGeneral = value; break;
      case 'classTwelveComputer': classTwelveComputer = value; break;
      case 'classTwelvePreMedical': classTwelvePreMedical = value; break;
      case 'classTwelvePreEngineering': classTwelvePreEngineering = value; break;
      case 'classTwelveCommerce': classTwelveCommerce = value; break;
      case 'classTwelveOthers': classTwelveOthers = value; break;
    }
  }

  String getValue(String fieldName) {
    switch (fieldName) {
      case 'ece': return ece;
      case 'kachi': return kachi;
      case 'classOne': return classOne;
      case 'classTwo': return classTwo;
      case 'classThree': return classThree;
      case 'classFour': return classFour;
      case 'classFive': return classFive;
      case 'classSix': return classSix;
      case 'classSeven': return classSeven;
      case 'classEight': return classEight;
      case 'classNineArtsGeneral': return classNineArtsGeneral;
      case 'classNineComputer': return classNineComputer;
      case 'classNineBiology': return classNineBiology;
      case 'classNineCommerce': return classNineCommerce;
      case 'classNineOthers': return classNineOthers;
      case 'classTenArtsGeneral': return classTenArtsGeneral;
      case 'classTenComputer': return classTenComputer;
      case 'classTenBiology': return classTenBiology;
      case 'classTenCommerce': return classTenCommerce;
      case 'classTenOthers': return classTenOthers;
      case 'classElevenArtsGeneral': return classElevenArtsGeneral;
      case 'classElevenComputer': return classElevenComputer;
      case 'classElevenPreMedical': return classElevenPreMedical;
      case 'classElevenPreEngineering': return classElevenPreEngineering;
      case 'classElevenCommerce': return classElevenCommerce;
      case 'classElevenOthers': return classElevenOthers;
      case 'classTwelveArtsGeneral': return classTwelveArtsGeneral;
      case 'classTwelveComputer': return classTwelveComputer;
      case 'classTwelvePreMedical': return classTwelvePreMedical;
      case 'classTwelvePreEngineering': return classTwelvePreEngineering;
      case 'classTwelveCommerce': return classTwelveCommerce;
      case 'classTwelveOthers': return classTwelveOthers;
      case 'total': return total.toString();
    }
    return fieldName;
  }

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
      classNineCommerce.toInt +
      classNineOthers.toInt +
      classTenArtsGeneral.toInt +
      classTenComputer.toInt +
      classTenBiology.toInt +
      classTenCommerce.toInt +
      classTenOthers.toInt +
      classElevenArtsGeneral.toInt +
      classElevenComputer.toInt +
      classElevenPreMedical.toInt +
      classElevenPreEngineering.toInt +
      classElevenCommerce.toInt +
      classElevenOthers.toInt +
      classTwelveArtsGeneral.toInt +
      classTwelveComputer.toInt +
      classTwelvePreMedical.toInt +
      classTwelvePreEngineering.toInt +
      classTwelveCommerce.toInt +
      classTwelveOthers.toInt;
  }

}
