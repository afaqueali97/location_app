import 'package:rsu_mobile/models/data_enumerator_model.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/models/school_model.dart';
import 'package:rsu_mobile/models/user_model.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class DummyData {

  static final bool debugMode = true;

  UserModel loginUser({required String username, required String password}){
    UserModel user = [
      UserModel(
        id: "1",
        name: "Isha",
        email: "isha@gmail.com",
        mobile: "0332-4555111",
        role: "Surveyor",
        password: "Tes@t123",
      ),
      UserModel(
        id: "2",
        name: "Bilawal Mehmood",
        email: "bilawal@gmail.com",
        mobile: "0332-4555111",
        role: "Surveyor",
        password: "Tes@t123",
        permissions: [
          'district-fetch',
          'asc-information-create',
          'asc-information-view',
          'asc-listing-fetch',
          'asc-listing-view',
          "ASC",
          "Flood",
          "GSP",
        ],
      ),
      UserModel(
        id: "3",
        name: "Abdul Salam",
        email: "abdul@gmail.com",
        mobile: "0332-3131111",
        role: "Surveyor",
        password: "Tes@t123",
        permissions: ['survey-list', 'survey-view'],
      ),
      UserModel(
        id: "1",
        enumeratorCode:"123144560",
        supervisorCode: "56454546",
        address: "Village",
        name: "Amjad Ali",
        email: "amjad@gmail.com",
        mobile: "0332-3131111",
        role: "Enumerator",
        password: "Tes@t123",
        supervisorName: "Farmanullah Memon",
        permissions: [
          'district-fetch',
          'asc-information-create',
          'asc-information-view',
          'asc-listing-fetch',
          'asc-listing-view',
        ],
      ),
      UserModel(
        id: "5",
        name: "Afaque Ali",
        email: "afaque@gmail.com",
        mobile: "0332-4555111",
        role: "Admin",
        password: "Tes@t123",
      ),
    ].firstWhere((element) => element.email == username && element.password == password, orElse: ()=> UserModel());
    return user;
  }

  SchoolModel getSchoolDataBySemisCode(String semisCode){
    SchoolModel school= [
      SchoolModel.fromJson({
        'semis_code': "123456789",
        "gps_coordinateslatitude": "27.79341927",
        "gps_coordinateslongitude": "68.27848569",
        "cluster_code": null,
        "school_name": "GBPS - MANZOOR BROHI",
        "phone": null,
        "address": "VILLAGE MANZOOR BROHI QAMBAR ROAD P.O RATODERO",
        "union_council": "KareemaBad",
        "taluka": "Ghotki",
        "district": "Ghotki",
        "division": "Ghotki",
        "level": "Primary",
        "shift": "Morning",
        "school_name_duplicate": "GBPS - MANZOOR BROHI",
        "status": "Functional",
        "shift_duplicate": "Morning",
        "level_duplicate": "Primary",
        "gender": "Mixed /Co-Education"
      })
    ].firstWhere((element) => element.semisCode == semisCode, orElse: ()=> SchoolModel());
  return school;
  }

  DataEnumeratorModel getDataEnumeratorById({required String id}){
    DataEnumeratorModel dataEnumeratorModel = [
      DataEnumeratorModel.named(
        id: "DE-10751117",
        name: "Rashid Latif",
        cnic: "43102-5481515-1",
        phone: "0333-7336461",
      ),
      DataEnumeratorModel.named(
        id: "DE-13812591",
        name: "Osama Ashraf Khan Tester",
        cnic: "42101-4214256-9",
        phone: "0341-2346789",
      ),

    ].firstWhere((element) => element.id == id , orElse: ()=> DataEnumeratorModel());
    return dataEnumeratorModel;
  }

  static List<ItemModel> get getSemisCodes => [
    ItemModel('123456789', 'GBPS - MANZOOR BROHI'),
    ItemModel('987654321', 'GBPS - ALI BROHI'),
    ItemModel('456789123', 'GBPS - KAMAL BROHI'),
    ItemModel('321654987', 'GBPS - SHAH BROHI'),
  ];


  //TODO: Add more sections as needed
  static List<ItemModel> get getASCSections => [
    ItemModel('A', 'General Information'),
    ItemModel('B', 'Infrastructure'),
    ItemModel('C', 'Basic & Advance Facilities'),
    ItemModel('D', 'Enrollment'),
    ItemModel('E', 'Minority, Refugees & Disability Enrollment'),
    ItemModel('F', 'Funds & Utilization'),
    ItemModel('G', 'Attacks on School and corporal Punishment'),
    ItemModel('H', 'Teaching and Non‐Teaching Information'),
    ItemModel('I', 'Working Teaching Staff Detail'),
    // ItemModel('I', 'Information of Data Provider'),
    // ItemModel('J', 'Data Collector / Enumerator'),
    // ItemModel('K', 'ASC Images'),
    // ItemModel('L', 'General Remarks'),
  ];


///General Information GI section_________________________________________________________________________________________________________________________

  static List<ItemModel> get getSchoolGenders => [
    ItemModel("1", "Boys School"),
    ItemModel("2", "Girls School"),
    ItemModel("3", "Mixed/Co-education"),
  ];

  static List<ItemModel> get getLocation => [
    ItemModel("1", "Urban"),
    ItemModel("0", "Rural"),
  ];

  static List<ItemModel> get getYesNoChoices => [
    ItemModel("1", "Yes"),
    ItemModel("0", "No")
  ];

  static List<ItemModel> get getSchoolLocated => [
    ItemModel('1','Soft Area'),
    ItemModel('2','Hard Area'),
  ];

  static List<ItemModel> get getShift => [
    ItemModel("1", "Morning"),
    ItemModel("2", "Afternoon"),
    ItemModel("3", "Both Shifts"),
  ];

  static List<ItemModel> get getLevel => [
    ItemModel("1", "Primary"),
    ItemModel("2", "Middle"),
    ItemModel("3", "Secondary"),
  ];

  static List<ItemModel> get getSchoolAdministration => [
    ItemModel("1", "Taluka Education Office(Male,Primary)"),
    ItemModel("2", "Taluka Education Office(Female,Primary)"),
    ItemModel("3", "Taluka Education Office(Male,Secondary)"),
    ItemModel("4", "Taluka Education Office(Female,Secondary)"),
  ];

  static List<ItemModel> get getSchoolStatus => [
    ItemModel("1", "Functional"),
    ItemModel("2", "Closed"),
  ];

  static List<ItemModel> get getDurationClose => [
    ItemModel("1", "Less then 1 year"),
    ItemModel("2", "Less then 2 years"),
    ItemModel("3", "Less then 3 years"),
    ItemModel("4", "4 years or more"),
    ItemModel("5", "Since 5 years"),
    ItemModel("6", "more than 5 years"),
  ];

  static List<ItemModel> get getMajorReasonClose => [
    ItemModel("1", "None-availability of Teacher"),
    ItemModel("2", "No Enrollment"),
    ItemModel("3", "School does not exist"),
    ItemModel("4", "Due to litigation"),
    ItemModel("5", "Due to Law-and-order situation of area"),
    ItemModel("6", "No population in the area"),
    ItemModel("7", "Other"),
  ];

  static List<ItemModel> get getSchoolAdopter => [
    ItemModel("1", "Under Education Management Organization (EMO)"),
    ItemModel("2", "Sindh Education Foundation (SEF)"),
    ItemModel("5", "Other"),
  ];

  /// Infrastructure section IS_________________________________________________________________________________________________________________________

  static List<ItemModel> get getBuildingOwnership => [
    ItemModel("1", "Government Building"),
    ItemModel("2", "SHARED with other Gov`t School Building"),
    ItemModel("3", "Rented"),
    ItemModel("4", "Other"),
  ];

  static List<ItemModel> get getBuildingType => [
    ItemModel("1", "Pukka/RCC/Tier Guarder"),
    ItemModel("2", "Katcha"),
    ItemModel("3", "Mixed"),
  ];

  static List<ItemModel> get getBuildingCondition => [
    ItemModel("1", "Satisfactory"),
    ItemModel("2", "Needs Repair"),
    ItemModel("3", "Dangerous"),
  ];

  static List<ItemModel> get getIfHasSecurity => [
    ItemModel("1", "Barbed Wired"),
    ItemModel("2", "CCTV Camera"),
    ItemModel("3", "Security Guard"),
    ItemModel("4", "Other"),
  ];

  /// Section G - Attacks on School and corporal Punishment_________________________________________________________________________________________________________________________
  static List<ItemModel> get getVictimAttackData => [
    ItemModel('01', 'School Building'),
    ItemModel('02', 'Personnel'),
    ItemModel('03', 'Student'),
  ];

  /// Information of Data Provider IDP_________________________________________________________________________________________________________________________

  static List<ItemModel> get getGenders => [
    ItemModel("1", "Male"),
    ItemModel("2", "Female"),
  ];

  static List<ItemModel> get getAdjacentSchoolType => [
    ItemModel("1", "Same Premises"),
    ItemModel("2", "Adjacent"),
    ItemModel("3", "Within 500 meters"),
  ];

  static List<ItemModel> get getDesignations => [
    ItemModel("1", "Principal /HM"),
    ItemModel("2", "In-charge"),
    ItemModel("3", "Teacher"),
    ItemModel("4", "Other"),
  ];

  static List<ItemModel> get getDataEnumerators => [
    ItemModel("DE-10751117", "Rashid Latif"),
    ItemModel("DE-13812591", "Osama Ashraf Khan Tester")
  ];

  static List<ItemModel> get getAddDataEnumerator => [
    ItemModel("0", "Add New"),
    ItemModel("1", "Select existing"),
  ];


  ///District, Taluka, UC, Deh and Village dummy values

  static List<ItemModel> get districtItems => [
    ItemModel('01', 'Hyderabad'),
    ItemModel('02', 'Matiari'),
    ItemModel('03', 'Sujawal'),
    ItemModel('04', 'Tando Allahyar'),
    ItemModel('05', 'Tando Muhammad Khan'),
  ];

  static List<ItemModel> get talukaItems => [
    ItemModel('01', 'Latifabad'),
    ItemModel('02', 'Qasimabad'),
    ItemModel('03', 'Hyderabad City'),
    ItemModel('04', 'Tando Jam'),
    ItemModel('05', 'Hala'),
  ];

  static List<ItemModel> get ucItems => [
    ItemModel('01', 'UC Phuleli'),
    ItemModel('02', 'UC Hussainabad'),
    ItemModel('03', 'UC Giddu'),
    ItemModel('04', 'UC Sehrish Nagar'),
    ItemModel('05', 'UC Masu Bhurgri'),
  ];

  static List<ItemModel> get dehItems => [
    ItemModel('01', 'Deh Khokhar'),
    ItemModel('02', 'Deh Shah Bukhari'),
    ItemModel('03', 'Deh Haji Gul'),
    ItemModel('04', 'Deh Rind'),
    ItemModel('05', 'Deh Rahu'),
  ];

  static List<ItemModel> get villageItems => [
    ItemModel('01', 'Village Gul Muhammad'),
    ItemModel('02', 'Village Sher Khan'),
    ItemModel('03', 'Village Allah Dino'),
    ItemModel('04', 'Village Jhando Mari'),
    ItemModel('05', 'Village Bhurgri'),
  ];

  static List<ItemModel> get getDistrictsData => [
        ItemModel('1', 'Ghotki',subtitle: '1'),
  ];

  static List<ItemModel> get getTalukasData => [
        ItemModel('1', 'Ghotki',subtitle: '1'),
    ];

    static List<ItemModel> get getUCData => [
        ItemModel('1', 'KareemaBad',subtitle: '1')
    ];

    static List<ItemModel> get getDehData => [
        ItemModel('1', 'Ibraheem goth',subtitle: '1')
    ];

    static List<ItemModel> get getVillageData => [
        ItemModel('1', 'Bahadur mahar district and tehsil ghotki',subtitle: '1'),
        ItemModel('2', 'Shaikh Muhla district and tehsil ghotki',subtitle: '1'),
        ItemModel('3', 'Guddo Siyal district and tehsil ghotki',subtitle: '1'),
        ItemModel('4', 'Soomar goth district and tehsil ghotki',subtitle: '1'),
        ItemModel('5', 'Memon goth district and tehsil ghotki',subtitle: '1'),
        ItemModel('6', 'Bhutta goth district and tehsil ghotki',subtitle: '1'),
    ];

  List<ItemModel> generateMissionItems(String dehName) {
    return List<ItemModel>.generate(25, (index) {
      final itemNumber = index + 1;
      final formattedNumber = itemNumber.toString().padLeft(2, '0');
      return ItemModel(
        formattedNumber,
        "${dehName}_M$formattedNumber",
      );
    });
  }

  ///_____________Section C_________________

  static List<ItemModel> get getAvailableNotAvailable => [
    ItemModel('01', 'Not Available'),
    ItemModel('02', 'Functional'),
    ItemModel('03', 'Non-functional'),
  ];

  static List<ItemModel> get statusOfElectrificationDetails => [
    ItemModel('01', 'Functional'),
    ItemModel('02', 'Partially Functional'),
    ItemModel('03', 'Non-functional'),
  ];

  static List<ItemModel> get getElectricitySourceItems => [
    ItemModel('01', 'KE/HESCO/SEPCO'),
    ItemModel('02', 'Solar System'),
    ItemModel('03', 'No Electricity Connection'),
  ];

  static List<ItemModel> get reasonForNoElectricConnectionItems => [
    ItemModel('01', 'Connection Disconnected'),
    ItemModel('02', 'No Electricity in the area'),
  ];

  static List<ItemModel> get functionalToiletConditionItems => [
    ItemModel('01', 'Satisfactory'),
    ItemModel('02', 'Needs Repair'),
  ];

  static List<ItemModel> get nonFunctionalToiletReasonsItems => [
    ItemModel('01', 'No Water'),
    ItemModel('02', 'No Drainage'),
    ItemModel('03', 'Damaged Condition'),
  ];

  static List<ItemModel> get getMeterDetails => [
    ItemModel('01', 'Meter Installed in School'),
    ItemModel('02', 'Not Installed'),
  ];

  static List<ItemModel> get heightOfBoundaryWallDetails => [
    ItemModel('01', 'Height of wall 6 ft'),
    ItemModel('02', 'less than 6 ft'),
  ];

  static List<ItemModel> get conditionOfBoundaryWallDetails => [
    ItemModel('01', 'Complete'),
    ItemModel('02', 'Incomplete'),
    ItemModel('03', 'Needs Repair'),
  ];

  static List<ItemModel> get waterDrinkingSourceDetails => [
    ItemModel('01', 'Hand Pump'),
    ItemModel('02', 'Bore/Machine'),
    ItemModel('03', 'Piped Water Supply'),
    ItemModel('04', 'Water Tanker'),
  ];

  static List<ItemModel> get drinkingWaterProvisionModeDetails => [
    ItemModel("01", 'Simple water cooler',),
    ItemModel("02", 'Electric water cooler',),
    ItemModel("03", 'Overhead water tank',),
    ItemModel("04", 'Pot/Matka'),
  ];

  static List<ItemModel> get getMobileServices => [
    ItemModel('01', 'Zong'),
    ItemModel('02', 'Telenor'),
    ItemModel('03', 'Jazz'),
    ItemModel('04', 'Ufone'),
    ItemModel('05', 'No Service'),
  ];

  static List<ItemModel> get firstAidItemsDetails => [
    ItemModel('01', 'Bandage'),
    ItemModel('02', 'Cotton'),
    ItemModel('03', 'Sanplastic'),
    ItemModel('04', 'Pyodine'),
    ItemModel('05', 'Other Medical Items'),
  ];

  static List<ItemModel> get sportsEquipmentDetails => [
    ItemModel('01', 'Basketball'),
    ItemModel('02', 'Thrownball'),
    ItemModel('03', 'Netball'),
    ItemModel('04', 'Table Tennis'),
    ItemModel('05', 'Handball'),
    ItemModel('06', 'Hockey'),
    ItemModel('07', 'Volleyball'),
    ItemModel('08', 'Football'),
    ItemModel('09', 'Badminton'),
    ItemModel('10', 'Cricket'),
    ItemModel('11', 'Others'),
  ];

  static List<ItemModel> get internetConnectionDetails => [
    ItemModel('01', 'Cable'),
    ItemModel('02', 'Wireless'),
  ];
  static List<ItemModel> get internetSignalCoverageOptions => [
    ItemModel('01', '2G'),
    ItemModel('02', '3G'),
    ItemModel('03', '4G'),
  ];

  static List<ItemModel> get getCanteenAdministrationOptions  => [
  ItemModel('01', 'Own by School'),
  ItemModel('02', 'By Third Party'),
  ];

}
