import '../../local_db/entities/school/asc_section_c_entity.dart';

class AscSectionCModel {
  int? id;
  int? ascId;

  // Basic Facilities
  String electricityAvailable = '';
  String reasonForNoElectricity = '';
  String statusOfElectrification = '';
  String electricitySource = '';
  String meterDetails = '';
  int noOfSolarPlates = 0;
  String boundaryWallAvailable = '';
  String heightOfBoundaryWall = '';
  String conditionOfBoundaryWall = '';
  String waterAvailable = '';
  String studentToiletFacility = '';
  String staffToiletFacility = '';
  String functionalToiletConditions = '';
  String nonFunctionalToiletReasons = '';


  String rampAvailable = '';
  String handWashFacility = '';

  // Lab Facilities
  String computerLabAvailable = '';
  String computerLabAttendantAvailable = '';
  String chemistryLabAvailable = '';
  String chemistryLabAttendantAvailable = '';
  String biologyLabAvailable = '';
  String biologyLabAttendantAvailable = '';
  String scienceLabAvailable = '';
  String scienceLabAttendantAvailable = '';
  String physicsLabAvailable = '';
  String physicsLabAttendantAvailable = '';
  String homeEconomicsLabAvailable = '';
  String homeEconomicsLabAttendantAvailable = '';

  String drinkingWaterSource = '';
  String drinkingWaterProvisionMode = '';
  String toiletLockSystemAvailable = '';
  String specialNeedsToiletAvailable = '';
  String studentsCanLockToilet = '';
  String soapAvailableAtHandWash = '';

  int functionalStudentToilets = 0;
  int nonFunctionalStudentToilets = 0;
  int functionalStaffToilets = 0;
  int nonFunctionalStaffToilets = 0;

  String firstAidItemsAvailable = '';
  int libraryBooksCount = 0;
  String sportsEquipmentAvailable = '';
  int treePlantationCount = 0;
  String internetConnectionType = '';
  String internetSignalCoverage = '';
  int playGroundArea = 0;

  String ictFacilityAvailable = '';
  String digitalFacilityForOnlineTeaching = '';

  String medicalFirstAidBox = '';
  String playGround = '';
  String library = '';
  String sportsEquipment = '';
  String treePlantation = '';
  String internetConnection = '';
  String mobileServiceAvailable = '';
  String hostel = '';
  String canteen = '';
  String auditorium = '';
  String noOfHostelRooms = '';
  String canteenAdministratedBy = '';
  String auditoriumScreenSoundSystem = '';

  // Facility Counts - Working
  int blackboardsWorking = 0;
  int whiteBoardsWorking = 0;
  int smartBoardWorking = 0;
  int noticeBoardWorking = 0;
  int studentChairsSingleDeskWorking = 0;
  int twoSeaterStudentDeskWorking = 0;
  int threeSeaterStudentDeskWorking = 0;
  int studentBenchesWorking = 0;
  int teacherChairsWorking = 0;
  int teacherTablesWorking = 0;
  int almirahsWorking = 0;
  int computersForLabWorking = 0;
  int computersForOfficeWorking = 0;
  int tabletSmartPhoneWorking = 0;
  int laptopChromebookWorking = 0;
  int fireExtinguisherWorking = 0;
  int scannerWorking = 0;
  int printerWorking = 0;
  int multiMediaProjectorWorking = 0;
  int ledTvForStudentWorking = 0;

  // Facility Counts - Repairable
  int blackboardsRepairable = 0;
  int whiteBoardsRepairable = 0;
  int smartBoardRepairable = 0;
  int noticeBoardRepairable = 0;
  int studentChairsSingleDeskRepairable = 0;
  int twoSeaterStudentDeskRepairable = 0;
  int threeSeaterStudentDeskRepairable = 0;
  int studentBenchesRepairable = 0;
  int teacherChairsRepairable = 0;
  int teacherTablesRepairable = 0;
  int almirahsRepairable = 0;
  int computersForLabRepairable = 0;
  int computersForOfficeRepairable = 0;
  int tabletSmartPhoneRepairable = 0;
  int laptopChromebookRepairable = 0;
  int fireExtinguisherRepairable = 0;
  int scannerRepairable = 0;
  int printerRepairable = 0;
  int multiMediaProjectorRepairable = 0;
  int ledTvForStudentRepairable = 0;

  // Facility Counts - Total
  int blackboardsTotal = 0;
  int whiteBoardsTotal = 0;
  int smartBoardTotal = 0;
  int noticeBoardTotal = 0;
  int studentChairsSingleDeskTotal = 0;
  int twoSeaterStudentDeskTotal = 0;
  int threeSeaterStudentDeskTotal = 0;
  int studentBenchesTotal = 0;
  int teacherChairsTotal = 0;
  int teacherTablesTotal = 0;
  int almirahsTotal = 0;
  int computersForLabTotal = 0;
  int computersForOfficeTotal = 0;
  int tabletSmartPhoneTotal = 0;
  int laptopChromebookTotal = 0;
  int fireExtinguisherTotal = 0;
  int scannerTotal = 0;
  int printerTotal = 0;
  int multiMediaProjectorTotal = 0;
  int ledTvForStudentTotal = 0;

  AscSectionCModel();

  bool get isEmpty =>
      electricityAvailable.isEmpty &&
          electricitySource.isEmpty &&
          boundaryWallAvailable.isEmpty &&
          waterAvailable.isEmpty &&
          studentToiletFacility.isEmpty &&
          staffToiletFacility.isEmpty &&
          rampAvailable.isEmpty &&
          handWashFacility.isEmpty &&
          computerLabAvailable.isEmpty &&
          chemistryLabAvailable.isEmpty &&
          biologyLabAvailable.isEmpty &&
          functionalToiletConditions.isEmpty &&
          nonFunctionalToiletReasons.isEmpty &&
          computerLabAttendantAvailable.isEmpty &&
          chemistryLabAttendantAvailable.isEmpty &&
          biologyLabAttendantAvailable.isEmpty &&
          scienceLabAttendantAvailable.isEmpty &&
          physicsLabAttendantAvailable.isEmpty &&
          homeEconomicsLabAttendantAvailable.isEmpty &&
          scienceLabAvailable.isEmpty &&
          physicsLabAvailable.isEmpty &&
          homeEconomicsLabAvailable.isEmpty &&
          ictFacilityAvailable.isEmpty &&
          digitalFacilityForOnlineTeaching.isEmpty &&
          medicalFirstAidBox.isEmpty &&
          playGround.isEmpty &&
          library.isEmpty &&
          sportsEquipment.isEmpty &&
          treePlantation.isEmpty &&
          internetSignalCoverage.isEmpty &&
          internetConnection.isEmpty &&
          mobileServiceAvailable.isEmpty &&
          hostel.isEmpty &&
          canteen.isEmpty &&
          auditorium.isEmpty &&
          blackboardsWorking == 0 &&
          whiteBoardsWorking == 0 &&
          smartBoardWorking == 0 &&
          noticeBoardWorking == 0 &&
          studentChairsSingleDeskWorking == 0 &&
          twoSeaterStudentDeskWorking == 0 &&
          threeSeaterStudentDeskWorking == 0 &&
          studentBenchesWorking == 0 &&
          teacherChairsWorking == 0 &&
          teacherTablesWorking == 0 &&
          almirahsWorking == 0 &&
          computersForLabWorking == 0 &&
          computersForOfficeWorking == 0 &&
          tabletSmartPhoneWorking == 0 &&
          laptopChromebookWorking == 0 &&
          fireExtinguisherWorking == 0 &&
          scannerWorking == 0 &&
          printerWorking == 0 &&
          multiMediaProjectorWorking == 0 &&
          ledTvForStudentWorking == 0 &&
          blackboardsRepairable == 0 &&
          whiteBoardsRepairable == 0 &&
          smartBoardRepairable == 0 &&
          noticeBoardRepairable == 0 &&
          studentChairsSingleDeskRepairable == 0 &&
          twoSeaterStudentDeskRepairable == 0 &&
          threeSeaterStudentDeskRepairable == 0 &&
          studentBenchesRepairable == 0 &&
          teacherChairsRepairable == 0 &&
          teacherTablesRepairable == 0 &&
          almirahsRepairable == 0 &&
          computersForLabRepairable == 0 &&
          computersForOfficeRepairable == 0 &&
          tabletSmartPhoneRepairable == 0 &&
          laptopChromebookRepairable == 0 &&
          fireExtinguisherRepairable == 0 &&
          scannerRepairable == 0 &&
          printerRepairable == 0 &&
          multiMediaProjectorRepairable == 0 &&
          ledTvForStudentRepairable == 0 &&
          noOfHostelRooms.isEmpty &&
          canteenAdministratedBy.isEmpty &&
          auditoriumScreenSoundSystem.isEmpty;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'asc_id': ascId,
      'electricity_available': electricityAvailable,
      'reason_for_no_electricity': reasonForNoElectricity,
      'status_of_electrification': statusOfElectrification,
      'electricity_source': electricitySource,
      'meter_details': meterDetails,
      'no_of_solar_plates': noOfSolarPlates,
      'boundary_wall_available': boundaryWallAvailable,
      'height_of_boundary_wall': heightOfBoundaryWall,
      'condition_of_boundary_wall': conditionOfBoundaryWall,
      'water_available': waterAvailable,
      'student_toilet_facility': studentToiletFacility,
      'staff_toilet_facility': staffToiletFacility,
      'functional_toilet_conditions': functionalToiletConditions,
      'non_functional_toilet_reasons': nonFunctionalToiletReasons,
      'ramp_available': rampAvailable,
      'hand_wash_facility': handWashFacility,
      'computer_lab_available': computerLabAvailable,
      'computer_lab_attendant_available': computerLabAttendantAvailable,
      'chemistry_lab_available': chemistryLabAvailable,
      'chemistry_lab_attendant_available': chemistryLabAttendantAvailable,
      'biology_lab_available': biologyLabAvailable,
      'biology_lab_attendant_available': biologyLabAttendantAvailable,
      'science_lab_available': scienceLabAvailable,
      'science_lab_attendant_available': scienceLabAttendantAvailable,
      'physics_lab_available': physicsLabAvailable,
      'physics_lab_attendant_available': physicsLabAttendantAvailable,
      'home_economics_lab_available': homeEconomicsLabAvailable,
      'home_economics_lab_attendant_available': homeEconomicsLabAttendantAvailable,
      'ict_facility_available': ictFacilityAvailable,
      'digital_facility_for_online_teaching': digitalFacilityForOnlineTeaching,
      'medical_first_aid_box': medicalFirstAidBox,
      'play_ground': playGround,
      'library': library,
      'sports_equipment': sportsEquipment,
      'tree_plantation': treePlantation,
      'internet_connection': internetConnection,
      'internet_signal_coverage': internetSignalCoverage,
      'mobile_service_available': mobileServiceAvailable,
      'hostel': hostel,
      'canteen': canteen,
      'auditorium': auditorium,
      'no_of_hostel_rooms': noOfHostelRooms,
      'canteen_administrated_by': canteenAdministratedBy,
      'auditorium_screen_sound_system': auditoriumScreenSoundSystem,
      // Working counts
      'blackboards_working': blackboardsWorking,
      'white_boards_working': whiteBoardsWorking,
      'smart_board_working': smartBoardWorking,
      'notice_board_working': noticeBoardWorking,
      'student_chairs_single_desk_working': studentChairsSingleDeskWorking,
      'two_seater_student_desk_working': twoSeaterStudentDeskWorking,
      'three_seater_student_desk_working': threeSeaterStudentDeskWorking,
      'student_benches_working': studentBenchesWorking,
      'teacher_chairs_working': teacherChairsWorking,
      'teacher_tables_working': teacherTablesWorking,
      'almirahs_working': almirahsWorking,
      'computers_for_lab_working': computersForLabWorking,
      'computers_for_office_working': computersForOfficeWorking,
      'tablet_smart_phone_working': tabletSmartPhoneWorking,
      'laptop_chromebook_working': laptopChromebookWorking,
      'fire_extinguisher_working': fireExtinguisherWorking,
      'scanner_working': scannerWorking,
      'printer_working': printerWorking,
      'multi_media_projector_working': multiMediaProjectorWorking,
      'led_tv_for_student_working': ledTvForStudentWorking,
      // Repairable counts
      'blackboards_repairable': blackboardsRepairable,
      'white_boards_repairable': whiteBoardsRepairable,
      'smart_board_repairable': smartBoardRepairable,
      'notice_board_repairable': noticeBoardRepairable,
      'student_chairs_single_desk_repairable': studentChairsSingleDeskRepairable,
      'two_seater_student_desk_repairable': twoSeaterStudentDeskRepairable,
      'three_seater_student_desk_repairable': threeSeaterStudentDeskRepairable,
      'student_benches_repairable': studentBenchesRepairable,
      'teacher_chairs_repairable': teacherChairsRepairable,
      'teacher_tables_repairable': teacherTablesRepairable,
      'almirahs_repairable': almirahsRepairable,
      'computers_for_lab_repairable': computersForLabRepairable,
      'computers_for_office_repairable': computersForOfficeRepairable,
      'tablet_smart_phone_repairable': tabletSmartPhoneRepairable,
      'laptop_chromebook_repairable': laptopChromebookRepairable,
      'fire_extinguisher_repairable': fireExtinguisherRepairable,
      'scanner_repairable': scannerRepairable,
      'printer_repairable': printerRepairable,
      'multi_media_projector_repairable': multiMediaProjectorRepairable,
      'led_tv_for_student_repairable': ledTvForStudentRepairable,
      // Total counts
      'blackboards_total': blackboardsTotal,
      'white_boards_total': whiteBoardsTotal,
      'smart_board_total': smartBoardTotal,
      'notice_board_total': noticeBoardTotal,
      'student_chairs_single_desk_total': studentChairsSingleDeskTotal,
      'two_seater_student_desk_total': twoSeaterStudentDeskTotal,
      'three_seater_student_desk_total': threeSeaterStudentDeskTotal,
      'student_benches_total': studentBenchesTotal,
      'teacher_chairs_total': teacherChairsTotal,
      'teacher_tables_total': teacherTablesTotal,
      'almirahs_total': almirahsTotal,
      'computers_for_lab_total': computersForLabTotal,
      'computers_for_office_total': computersForOfficeTotal,
      'tablet_smart_phone_total': tabletSmartPhoneTotal,
      'laptop_chromebook_total': laptopChromebookTotal,
      'fire_extinguisher_total': fireExtinguisherTotal,
      'scanner_total': scannerTotal,
      'printer_total': printerTotal,
      'multi_media_projector_total': multiMediaProjectorTotal,
      'led_tv_for_student_total': ledTvForStudentTotal,
    };
  }

  factory AscSectionCModel.fromJson(Map<String, dynamic> json) {
    return AscSectionCModel()
      ..id = json['id']
      ..ascId = json['asc_id']
      ..electricityAvailable = json['electricity_available'] ?? ''
      ..reasonForNoElectricity = json['reason_for_no_electricity'] ?? ''
      ..statusOfElectrification = json['status_of_electrification'] ?? ''
      ..electricitySource = json['electricity_source'] ?? ''
      ..meterDetails = json['meter_details'] ?? ''
      ..noOfSolarPlates = json['no_of_solar_plates'] ?? ''
      ..boundaryWallAvailable = json['boundary_wall_available'] ?? ''
      ..heightOfBoundaryWall = json['height_of_boundary_wall'] ?? ''
      ..conditionOfBoundaryWall = json['condition_of_boundary_wall'] ?? ''
      ..waterAvailable = json['water_available'] ?? ''
      ..studentToiletFacility = json['student_toilet_facility'] ?? ''
      ..staffToiletFacility = json['staff_toilet_facility'] ?? ''
      ..functionalToiletConditions = json['functional_toilet_conditions'] ?? ''
      ..nonFunctionalToiletReasons = json['non_functional_toilet_reasons'] ?? ''
      ..rampAvailable = json['ramp_available'] ?? ''
      ..handWashFacility = json['hand_wash_facility'] ?? ''
      ..computerLabAvailable = json['computer_lab_available'] ?? ''
      ..computerLabAttendantAvailable = json['computer_lab_attendant_available'] ?? ''
      ..chemistryLabAvailable = json['chemistry_lab_available'] ?? ''
      ..chemistryLabAttendantAvailable = json['chemistry_lab_attendant_available'] ?? ''
      ..biologyLabAvailable = json['biology_lab_available'] ?? ''
      ..biologyLabAttendantAvailable = json['biology_lab_attendant_available'] ?? ''
      ..scienceLabAvailable = json['science_lab_available'] ?? ''
      ..scienceLabAttendantAvailable = json['science_lab_attendant_available'] ?? ''
      ..physicsLabAvailable = json['physics_lab_available'] ?? ''
      ..physicsLabAttendantAvailable = json['physics_lab_attendant_available'] ?? ''
      ..homeEconomicsLabAvailable = json['home_economics_lab_available'] ?? ''
      ..homeEconomicsLabAttendantAvailable = json['home_economics_lab_attendant_available'] ?? ''
      ..ictFacilityAvailable = json['ict_facility_available'] ?? ''
      ..digitalFacilityForOnlineTeaching = json['digital_facility_for_online_teaching'] ?? ''
      ..medicalFirstAidBox = json['medical_first_aid_box'] ?? ''
      ..playGround = json['play_ground'] ?? ''
      ..library = json['library'] ?? ''
      ..sportsEquipment = json['sports_equipment'] ?? ''
      ..treePlantation = json['tree_plantation'] ?? ''
      ..internetConnection = json['internet_connection'] ?? ''
      ..internetSignalCoverage = json['internet_signal_coverage'] ?? ''
      ..mobileServiceAvailable = json['mobile_service_available'] ?? ''
      ..hostel = json['hostel'] ?? ''
      ..canteen = json['canteen'] ?? ''
      ..auditorium = json['auditorium'] ?? ''
      ..noOfHostelRooms = json['no_of_hostel_rooms'] ?? ''
      ..canteenAdministratedBy = json['canteen_administrated_by'] ?? ''
      ..auditoriumScreenSoundSystem = json['auditorium_screen_sound_system'] ?? ''
    // Working counts
      ..blackboardsWorking = json['blackboards_working'] ?? 0
      ..whiteBoardsWorking = json['white_boards_working'] ?? 0
      ..smartBoardWorking = json['smart_board_working'] ?? 0
      ..noticeBoardWorking = json['notice_board_working'] ?? 0
      ..studentChairsSingleDeskWorking = json['student_chairs_single_desk_working'] ?? 0
      ..twoSeaterStudentDeskWorking = json['two_seater_student_desk_working'] ?? 0
      ..threeSeaterStudentDeskWorking = json['three_seater_student_desk_working'] ?? 0
      ..studentBenchesWorking = json['student_benches_working'] ?? 0
      ..teacherChairsWorking = json['teacher_chairs_working'] ?? 0
      ..teacherTablesWorking = json['teacher_tables_working'] ?? 0
      ..almirahsWorking = json['almirahs_working'] ?? 0
      ..computersForLabWorking = json['computers_for_lab_working'] ?? 0
      ..computersForOfficeWorking = json['computers_for_office_working'] ?? 0
      ..tabletSmartPhoneWorking = json['tablet_smart_phone_working'] ?? 0
      ..laptopChromebookWorking = json['laptop_chromebook_working'] ?? 0
      ..fireExtinguisherWorking = json['fire_extinguisher_working'] ?? 0
      ..scannerWorking = json['scanner_working'] ?? 0
      ..printerWorking = json['printer_working'] ?? 0
      ..multiMediaProjectorWorking = json['multi_media_projector_working'] ?? 0
      ..ledTvForStudentWorking = json['led_tv_for_student_working'] ?? 0
    // Repairable counts
      ..blackboardsRepairable = json['blackboards_repairable'] ?? 0
      ..whiteBoardsRepairable = json['white_boards_repairable'] ?? 0
      ..smartBoardRepairable = json['smart_board_repairable'] ?? 0
      ..noticeBoardRepairable = json['notice_board_repairable'] ?? 0
      ..studentChairsSingleDeskRepairable = json['student_chairs_single_desk_repairable'] ?? 0
      ..twoSeaterStudentDeskRepairable = json['two_seater_student_desk_repairable'] ?? 0
      ..threeSeaterStudentDeskRepairable = json['three_seater_student_desk_repairable'] ?? 0
      ..studentBenchesRepairable = json['student_benches_repairable'] ?? 0
      ..teacherChairsRepairable = json['teacher_chairs_repairable'] ?? 0
      ..teacherTablesRepairable = json['teacher_tables_repairable'] ?? 0
      ..almirahsRepairable = json['almirahs_repairable'] ?? 0
      ..computersForLabRepairable = json['computers_for_lab_repairable'] ?? 0
      ..computersForOfficeRepairable = json['computers_for_office_repairable'] ?? 0
      ..tabletSmartPhoneRepairable = json['tablet_smart_phone_repairable'] ?? 0
      ..laptopChromebookRepairable = json['laptop_chromebook_repairable'] ?? 0
      ..fireExtinguisherRepairable = json['fire_extinguisher_repairable'] ?? 0
      ..scannerRepairable = json['scanner_repairable'] ?? 0
      ..printerRepairable = json['printer_repairable'] ?? 0
      ..multiMediaProjectorRepairable = json['multi_media_projector_repairable'] ?? 0
      ..ledTvForStudentRepairable = json['led_tv_for_student_repairable'] ?? 0
    // Total counts
      ..blackboardsTotal = json['blackboards_total'] ?? 0
      ..whiteBoardsTotal = json['white_boards_total'] ?? 0
      ..smartBoardTotal = json['smart_board_total'] ?? 0
      ..noticeBoardTotal = json['notice_board_total'] ?? 0
      ..studentChairsSingleDeskTotal = json['student_chairs_single_desk_total'] ?? 0
      ..twoSeaterStudentDeskTotal = json['two_seater_student_desk_total'] ?? 0
      ..threeSeaterStudentDeskTotal = json['three_seater_student_desk_total'] ?? 0
      ..studentBenchesTotal = json['student_benches_total'] ?? 0
      ..teacherChairsTotal = json['teacher_chairs_total'] ?? 0
      ..teacherTablesTotal = json['teacher_tables_total'] ?? 0
      ..almirahsTotal = json['almirahs_total'] ?? 0
      ..computersForLabTotal = json['computers_for_lab_total'] ?? 0
      ..computersForOfficeTotal = json['computers_for_office_total'] ?? 0
      ..tabletSmartPhoneTotal = json['tablet_smart_phone_total'] ?? 0
      ..laptopChromebookTotal = json['laptop_chromebook_total'] ?? 0
      ..fireExtinguisherTotal = json['fire_extinguisher_total'] ?? 0
      ..scannerTotal = json['scanner_total'] ?? 0
      ..printerTotal = json['printer_total'] ?? 0
      ..multiMediaProjectorTotal = json['multi_media_projector_total'] ?? 0
      ..ledTvForStudentTotal = json['led_tv_for_student_total'] ?? 0;
  }

  AscSectionCEntity toEntity() {
    return AscSectionCEntity(
      id: id,
      ascId: ascId,
      electricityAvailable: electricityAvailable,
      reasonForNoElectricity: reasonForNoElectricity,
      statusOfElectrification: statusOfElectrification,
      electricitySource: electricitySource,
      meterDetails: meterDetails,
      noOfSolarPlates: noOfSolarPlates,
      boundaryWallAvailable: boundaryWallAvailable,
      heightOfBoundaryWall: heightOfBoundaryWall,
      conditionOfBoundaryWall: conditionOfBoundaryWall,
      waterAvailable: waterAvailable,
      studentToiletFacility: studentToiletFacility,
      staffToiletFacility: staffToiletFacility,
      functionalToiletConditions: functionalToiletConditions,
      nonFunctionalToiletReasons: nonFunctionalToiletReasons,
      rampAvailable: rampAvailable,
      drinkingWaterSource: drinkingWaterSource,
      drinkingWaterProvisionMode: drinkingWaterProvisionMode,
      toiletLockSystemAvailable: toiletLockSystemAvailable,
      specialNeedsToiletAvailable: specialNeedsToiletAvailable,
      studentsCanLockToilet: studentsCanLockToilet,
      soapAvailableAtHandWash: soapAvailableAtHandWash,
      functionalStudentToilets: functionalStudentToilets,
      nonFunctionalStudentToilets: nonFunctionalStudentToilets,
      functionalStaffToilets: functionalStaffToilets,
      nonFunctionalStaffToilets: nonFunctionalStaffToilets,
      firstAidItemsAvailable: firstAidItemsAvailable,
      libraryBooksCount: libraryBooksCount,
      sportsEquipmentAvailable: sportsEquipmentAvailable,
      treePlantationCount: treePlantationCount,
      internetConnectionType: internetConnectionType,
      internetSignalCoverage: internetSignalCoverage,
      playGroundArea: playGroundArea,
      handWashFacility: handWashFacility,
      computerLabAvailable: computerLabAvailable,
      computerLabAttendantAvailable: computerLabAttendantAvailable,
      chemistryLabAvailable: chemistryLabAvailable,
      chemistryLabAttendantAvailable: chemistryLabAttendantAvailable,
      biologyLabAvailable: biologyLabAvailable,
      biologyLabAttendantAvailable: biologyLabAttendantAvailable,
      scienceLabAvailable: scienceLabAvailable,
      scienceLabAttendantAvailable: scienceLabAttendantAvailable,
      physicsLabAvailable: physicsLabAvailable,
      physicsLabAttendantAvailable: physicsLabAttendantAvailable,
      homeEconomicsLabAvailable: homeEconomicsLabAvailable,
      homeEconomicsLabAttendantAvailable: homeEconomicsLabAttendantAvailable,
      ictFacilityAvailable: ictFacilityAvailable,
      digitalFacilityForOnlineTeaching: digitalFacilityForOnlineTeaching,
      medicalFirstAidBox: medicalFirstAidBox,
      playGround: playGround,
      library: library,
      sportsEquipment: sportsEquipment,
      treePlantation: treePlantation,
      internetConnection: internetConnection,
      mobileServiceAvailable: mobileServiceAvailable,
      hostel: hostel,
      canteen: canteen,
      auditorium: auditorium,
      noOfHostelRooms: noOfHostelRooms,
      canteenAdministratedBy: canteenAdministratedBy,
      auditoriumScreenSoundSystem: auditoriumScreenSoundSystem,
      // Working counts
      blackboardsWorking: blackboardsWorking,
      whiteBoardsWorking: whiteBoardsWorking,
      smartBoardWorking: smartBoardWorking,
      noticeBoardWorking: noticeBoardWorking,
      studentChairsSingleDeskWorking: studentChairsSingleDeskWorking,
      twoSeaterStudentDeskWorking: twoSeaterStudentDeskWorking,
      threeSeaterStudentDeskWorking: threeSeaterStudentDeskWorking,
      studentBenchesWorking: studentBenchesWorking,
      teacherChairsWorking: teacherChairsWorking,
      teacherTablesWorking: teacherTablesWorking,
      almirahsWorking: almirahsWorking,
      computersForLabWorking: computersForLabWorking,
      computersForOfficeWorking: computersForOfficeWorking,
      tabletSmartPhoneWorking: tabletSmartPhoneWorking,
      laptopChromebookWorking: laptopChromebookWorking,
      fireExtinguisherWorking: fireExtinguisherWorking,
      scannerWorking: scannerWorking,
      printerWorking: printerWorking,
      multiMediaProjectorWorking: multiMediaProjectorWorking,
      ledTvForStudentWorking: ledTvForStudentWorking,
      // Repairable counts
      blackboardsRepairable: blackboardsRepairable,
      whiteBoardsRepairable: whiteBoardsRepairable,
      smartBoardRepairable: smartBoardRepairable,
      noticeBoardRepairable: noticeBoardRepairable,
      studentChairsSingleDeskRepairable: studentChairsSingleDeskRepairable,
      twoSeaterStudentDeskRepairable: twoSeaterStudentDeskRepairable,
      threeSeaterStudentDeskRepairable: threeSeaterStudentDeskRepairable,
      studentBenchesRepairable: studentBenchesRepairable,
      teacherChairsRepairable: teacherChairsRepairable,
      teacherTablesRepairable: teacherTablesRepairable,
      almirahsRepairable: almirahsRepairable,
      computersForLabRepairable: computersForLabRepairable,
      computersForOfficeRepairable: computersForOfficeRepairable,
      tabletSmartPhoneRepairable: tabletSmartPhoneRepairable,
      laptopChromebookRepairable: laptopChromebookRepairable,
      fireExtinguisherRepairable: fireExtinguisherRepairable,
      scannerRepairable: scannerRepairable,
      printerRepairable: printerRepairable,
      multiMediaProjectorRepairable: multiMediaProjectorRepairable,
      ledTvForStudentRepairable: ledTvForStudentRepairable,
      // Total counts
      blackboardsTotal: blackboardsTotal,
      whiteBoardsTotal: whiteBoardsTotal,
      smartBoardTotal: smartBoardTotal,
      noticeBoardTotal: noticeBoardTotal,
      studentChairsSingleDeskTotal: studentChairsSingleDeskTotal,
      twoSeaterStudentDeskTotal: twoSeaterStudentDeskTotal,
      threeSeaterStudentDeskTotal: threeSeaterStudentDeskTotal,
      studentBenchesTotal: studentBenchesTotal,
      teacherChairsTotal: teacherChairsTotal,
      teacherTablesTotal: teacherTablesTotal,
      almirahsTotal: almirahsTotal,
      computersForLabTotal: computersForLabTotal,
      computersForOfficeTotal: computersForOfficeTotal,
      tabletSmartPhoneTotal: tabletSmartPhoneTotal,
      laptopChromebookTotal: laptopChromebookTotal,
      fireExtinguisherTotal: fireExtinguisherTotal,
      scannerTotal: scannerTotal,
      printerTotal: printerTotal,
      multiMediaProjectorTotal: multiMediaProjectorTotal,
      ledTvForStudentTotal: ledTvForStudentTotal,
    );
  }

  factory AscSectionCModel.fromEntity(AscSectionCEntity entity) {
    return AscSectionCModel()
      ..id = entity.id
      ..ascId = entity.ascId
      ..electricityAvailable = entity.electricityAvailable
      ..reasonForNoElectricity = entity.reasonForNoElectricity
      ..statusOfElectrification = entity.statusOfElectrification
      ..electricitySource = entity.electricitySource
      ..meterDetails = entity.meterDetails
      ..noOfSolarPlates = entity.noOfSolarPlates
      ..boundaryWallAvailable = entity.boundaryWallAvailable
      ..heightOfBoundaryWall = entity.heightOfBoundaryWall
      ..conditionOfBoundaryWall = entity.conditionOfBoundaryWall
      ..waterAvailable = entity.waterAvailable
      ..studentToiletFacility = entity.studentToiletFacility
      ..staffToiletFacility = entity.staffToiletFacility
      ..functionalToiletConditions = entity.functionalToiletConditions
      ..nonFunctionalToiletReasons = entity.nonFunctionalToiletReasons
      ..rampAvailable = entity.rampAvailable
      ///
      ..drinkingWaterSource = entity.drinkingWaterSource
      ..drinkingWaterProvisionMode = entity.drinkingWaterProvisionMode
      ..toiletLockSystemAvailable = entity.toiletLockSystemAvailable
      ..specialNeedsToiletAvailable = entity.specialNeedsToiletAvailable
      ..studentsCanLockToilet = entity.studentsCanLockToilet
      ..soapAvailableAtHandWash = entity.soapAvailableAtHandWash
      ..functionalStudentToilets = entity.functionalStudentToilets
      ..nonFunctionalStudentToilets = entity.nonFunctionalStudentToilets
      ..functionalStaffToilets = entity.functionalStaffToilets
      ..nonFunctionalStaffToilets = entity.nonFunctionalStaffToilets
      ..firstAidItemsAvailable = entity.firstAidItemsAvailable
      ..libraryBooksCount = entity.libraryBooksCount
      ..sportsEquipmentAvailable = entity.sportsEquipmentAvailable
      ..treePlantationCount = entity.treePlantationCount
      ..internetConnectionType = entity.internetConnectionType
      ..internetSignalCoverage = entity.internetSignalCoverage
      ..playGroundArea = entity.playGroundArea
    ///
      ..handWashFacility = entity.handWashFacility
      ..computerLabAvailable = entity.computerLabAvailable
      ..computerLabAttendantAvailable = entity.computerLabAttendantAvailable
      ..chemistryLabAvailable = entity.chemistryLabAvailable
      ..chemistryLabAttendantAvailable = entity.chemistryLabAttendantAvailable
      ..biologyLabAvailable = entity.biologyLabAvailable
      ..biologyLabAttendantAvailable = entity.biologyLabAttendantAvailable
      ..scienceLabAvailable = entity.scienceLabAvailable
      ..scienceLabAttendantAvailable = entity.scienceLabAttendantAvailable
      ..physicsLabAvailable = entity.physicsLabAvailable
      ..physicsLabAttendantAvailable = entity.physicsLabAttendantAvailable
      ..homeEconomicsLabAvailable = entity.homeEconomicsLabAvailable
      ..homeEconomicsLabAttendantAvailable = entity.homeEconomicsLabAttendantAvailable
      ..ictFacilityAvailable = entity.ictFacilityAvailable
      ..digitalFacilityForOnlineTeaching = entity.digitalFacilityForOnlineTeaching
      ..medicalFirstAidBox = entity.medicalFirstAidBox
      ..playGround = entity.playGround
      ..library = entity.library
      ..sportsEquipment = entity.sportsEquipment
      ..treePlantation = entity.treePlantation
      ..internetConnection = entity.internetConnection
      ..mobileServiceAvailable = entity.mobileServiceAvailable
      ..hostel = entity.hostel
      ..canteen = entity.canteen
      ..auditorium = entity.auditorium
      ..noOfHostelRooms = entity.noOfHostelRooms
      ..canteenAdministratedBy = entity.canteenAdministratedBy
      ..auditoriumScreenSoundSystem = entity.auditoriumScreenSoundSystem
    // Working counts
      ..blackboardsWorking = entity.blackboardsWorking
      ..whiteBoardsWorking = entity.whiteBoardsWorking
      ..smartBoardWorking = entity.smartBoardWorking
      ..noticeBoardWorking = entity.noticeBoardWorking
      ..studentChairsSingleDeskWorking = entity.studentChairsSingleDeskWorking
      ..twoSeaterStudentDeskWorking = entity.twoSeaterStudentDeskWorking
      ..threeSeaterStudentDeskWorking = entity.threeSeaterStudentDeskWorking
      ..studentBenchesWorking = entity.studentBenchesWorking
      ..teacherChairsWorking = entity.teacherChairsWorking
      ..teacherTablesWorking = entity.teacherTablesWorking
      ..almirahsWorking = entity.almirahsWorking
      ..computersForLabWorking = entity.computersForLabWorking
      ..computersForOfficeWorking = entity.computersForOfficeWorking
      ..tabletSmartPhoneWorking = entity.tabletSmartPhoneWorking
      ..laptopChromebookWorking = entity.laptopChromebookWorking
      ..fireExtinguisherWorking = entity.fireExtinguisherWorking
      ..scannerWorking = entity.scannerWorking
      ..printerWorking = entity.printerWorking
      ..multiMediaProjectorWorking = entity.multiMediaProjectorWorking
      ..ledTvForStudentWorking = entity.ledTvForStudentWorking
    // Repairable counts
      ..blackboardsRepairable = entity.blackboardsRepairable
      ..whiteBoardsRepairable = entity.whiteBoardsRepairable
      ..smartBoardRepairable = entity.smartBoardRepairable
      ..noticeBoardRepairable = entity.noticeBoardRepairable
      ..studentChairsSingleDeskRepairable = entity.studentChairsSingleDeskRepairable
      ..twoSeaterStudentDeskRepairable = entity.twoSeaterStudentDeskRepairable
      ..threeSeaterStudentDeskRepairable = entity.threeSeaterStudentDeskRepairable
      ..studentBenchesRepairable = entity.studentBenchesRepairable
      ..teacherChairsRepairable = entity.teacherChairsRepairable
      ..teacherTablesRepairable = entity.teacherTablesRepairable
      ..almirahsRepairable = entity.almirahsRepairable
      ..computersForLabRepairable = entity.computersForLabRepairable
      ..computersForOfficeRepairable = entity.computersForOfficeRepairable
      ..tabletSmartPhoneRepairable = entity.tabletSmartPhoneRepairable
      ..laptopChromebookRepairable = entity.laptopChromebookRepairable
      ..fireExtinguisherRepairable = entity.fireExtinguisherRepairable
      ..scannerRepairable = entity.scannerRepairable
      ..printerRepairable = entity.printerRepairable
      ..multiMediaProjectorRepairable = entity.multiMediaProjectorRepairable
      ..ledTvForStudentRepairable = entity.ledTvForStudentRepairable
    // Total counts
      ..blackboardsTotal = entity.blackboardsTotal
      ..whiteBoardsTotal = entity.whiteBoardsTotal
      ..smartBoardTotal = entity.smartBoardTotal
      ..noticeBoardTotal = entity.noticeBoardTotal
      ..studentChairsSingleDeskTotal = entity.studentChairsSingleDeskTotal
      ..twoSeaterStudentDeskTotal = entity.twoSeaterStudentDeskTotal
      ..threeSeaterStudentDeskTotal = entity.threeSeaterStudentDeskTotal
      ..studentBenchesTotal = entity.studentBenchesTotal
      ..teacherChairsTotal = entity.teacherChairsTotal
      ..teacherTablesTotal = entity.teacherTablesTotal
      ..almirahsTotal = entity.almirahsTotal
      ..computersForLabTotal = entity.computersForLabTotal
      ..computersForOfficeTotal = entity.computersForOfficeTotal
      ..tabletSmartPhoneTotal = entity.tabletSmartPhoneTotal
      ..laptopChromebookTotal = entity.laptopChromebookTotal
      ..fireExtinguisherTotal = entity.fireExtinguisherTotal
      ..scannerTotal = entity.scannerTotal
      ..printerTotal = entity.printerTotal
      ..multiMediaProjectorTotal = entity.multiMediaProjectorTotal
      ..ledTvForStudentTotal = entity.ledTvForStudentTotal;
  }

  @override
  String toString() {
    return 'AscSectionCModel{id: $id, ascId: $ascId, electricityAvailable: $electricityAvailable, electricitySource: $electricitySource, meterDetails: $meterDetails, noOfSolarPlates: $noOfSolarPlates, boundaryWallAvailable: $boundaryWallAvailable, heightOfBoundaryWall: $heightOfBoundaryWall, conditionOfBoundaryWall: $conditionOfBoundaryWall, waterAvailable: $waterAvailable, studentToiletFacility: $studentToiletFacility, staffToiletFacility: $staffToiletFacility, rampAvailable: $rampAvailable, handWashFacility: $handWashFacility, computerLabAvailable: $computerLabAvailable, computerLabAttendantAvailable: $computerLabAttendantAvailable, chemistryLabAvailable: $chemistryLabAvailable, chemistryLabAttendantAvailable: $chemistryLabAttendantAvailable, biologyLabAvailable: $biologyLabAvailable, biologyLabAttendantAvailable: $biologyLabAttendantAvailable, scienceLabAvailable: $scienceLabAvailable, scienceLabAttendantAvailable: $scienceLabAttendantAvailable, physicsLabAvailable: $physicsLabAvailable, physicsLabAttendantAvailable: $physicsLabAttendantAvailable, homeEconomicsLabAvailable: $homeEconomicsLabAvailable, homeEconomicsLabAttendantAvailable: $homeEconomicsLabAttendantAvailable, drinkingWaterSource: $drinkingWaterSource, drinkingWaterProvisionMode: $drinkingWaterProvisionMode, toiletLockSystemAvailable: $toiletLockSystemAvailable, specialNeedsToiletAvailable: $specialNeedsToiletAvailable, studentsCanLockToilet: $studentsCanLockToilet, soapAvailableAtHandWash: $soapAvailableAtHandWash, functionalStudentToilets: $functionalStudentToilets, nonFunctionalStudentToilets: $nonFunctionalStudentToilets, functionalStaffToilets: $functionalStaffToilets, nonFunctionalStaffToilets: $nonFunctionalStaffToilets, firstAidItemsAvailable: $firstAidItemsAvailable, libraryBooksCount: $libraryBooksCount, sportsEquipmentAvailable: $sportsEquipmentAvailable, treePlantationCount: $treePlantationCount, internetConnectionType: $internetConnectionType, playGroundArea: $playGroundArea, ictFacilityAvailable: $ictFacilityAvailable, digitalFacilityForOnlineTeaching: $digitalFacilityForOnlineTeaching, medicalFirstAidBox: $medicalFirstAidBox, playGround: $playGround, library: $library, sportsEquipment: $sportsEquipment, treePlantation: $treePlantation, internetConnection: $internetConnection, mobileServiceAvailable: $mobileServiceAvailable, hostel: $hostel, canteen: $canteen, auditorium: $auditorium, blackboardsWorking: $blackboardsWorking, whiteBoardsWorking: $whiteBoardsWorking, smartBoardWorking: $smartBoardWorking, noticeBoardWorking: $noticeBoardWorking, studentChairsSingleDeskWorking: $studentChairsSingleDeskWorking, twoSeaterStudentDeskWorking: $twoSeaterStudentDeskWorking, threeSeaterStudentDeskWorking: $threeSeaterStudentDeskWorking, studentBenchesWorking: $studentBenchesWorking, teacherChairsWorking: $teacherChairsWorking, teacherTablesWorking: $teacherTablesWorking, almirahsWorking: $almirahsWorking, computersForLabWorking: $computersForLabWorking, computersForOfficeWorking: $computersForOfficeWorking, tabletSmartPhoneWorking: $tabletSmartPhoneWorking, laptopChromebookWorking: $laptopChromebookWorking, fireExtinguisherWorking: $fireExtinguisherWorking, scannerWorking: $scannerWorking, printerWorking: $printerWorking, multiMediaProjectorWorking: $multiMediaProjectorWorking, ledTvForStudentWorking: $ledTvForStudentWorking, blackboardsRepairable: $blackboardsRepairable, whiteBoardsRepairable: $whiteBoardsRepairable, smartBoardRepairable: $smartBoardRepairable, noticeBoardRepairable: $noticeBoardRepairable, studentChairsSingleDeskRepairable: $studentChairsSingleDeskRepairable, twoSeaterStudentDeskRepairable: $twoSeaterStudentDeskRepairable, threeSeaterStudentDeskRepairable: $threeSeaterStudentDeskRepairable, studentBenchesRepairable: $studentBenchesRepairable, teacherChairsRepairable: $teacherChairsRepairable, teacherTablesRepairable: $teacherTablesRepairable, almirahsRepairable: $almirahsRepairable, computersForLabRepairable: $computersForLabRepairable, computersForOfficeRepairable: $computersForOfficeRepairable, tabletSmartPhoneRepairable: $tabletSmartPhoneRepairable, laptopChromebookRepairable: $laptopChromebookRepairable, fireExtinguisherRepairable: $fireExtinguisherRepairable, scannerRepairable: $scannerRepairable, printerRepairable: $printerRepairable, multiMediaProjectorRepairable: $multiMediaProjectorRepairable, ledTvForStudentRepairable: $ledTvForStudentRepairable, blackboardsTotal: $blackboardsTotal, whiteBoardsTotal: $whiteBoardsTotal, smartBoardTotal: $smartBoardTotal, noticeBoardTotal: $noticeBoardTotal, studentChairsSingleDeskTotal: $studentChairsSingleDeskTotal, twoSeaterStudentDeskTotal: $twoSeaterStudentDeskTotal, threeSeaterStudentDeskTotal: $threeSeaterStudentDeskTotal, studentBenchesTotal: $studentBenchesTotal, teacherChairsTotal: $teacherChairsTotal, teacherTablesTotal: $teacherTablesTotal, almirahsTotal: $almirahsTotal, computersForLabTotal: $computersForLabTotal, computersForOfficeTotal: $computersForOfficeTotal, tabletSmartPhoneTotal: $tabletSmartPhoneTotal, laptopChromebookTotal: $laptopChromebookTotal, fireExtinguisherTotal: $fireExtinguisherTotal, scannerTotal: $scannerTotal, printerTotal: $printerTotal, multiMediaProjectorTotal: $multiMediaProjectorTotal, ledTvForStudentTotal: $ledTvForStudentTotal}';
  }
}