
const String kBaseURL = "http://paidar.sapphirecs.net:8000/api/"; // Staging URL

const String kLoginURL = "${kBaseURL}login";


const String kConnectionCheckURL = "${kBaseURL}check_connection";
const String kVersionCheckURL = "${kBaseURL}get_latest_version";

// Metadata URLs
const String kGetProvinceListURL = "${kBaseURL}provinces";
const String kGetDivisionListURL = '${kBaseURL}divisions';
const String kGetDistrictListURL = "${kBaseURL}districts";
const String kGetTalukaListByDistrictIdURL = "${kBaseURL}Tehsils";
const String kGetUnionCouncilListByTalukaIdURL = "${kBaseURL}ucs";
const String kGetDehListByUCIdURL = "${kBaseURL}dehs";
const String kGetVillageListByUcIdURL = "${kBaseURL}villages";

// Survey HH URLS
const String kSaveHouseholdSurveyCombinedURL = "${kBaseURL}submit-all-services";