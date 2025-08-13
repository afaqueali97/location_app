/*Created By: Amjad Jamali on 15-Aug-2023*/

import 'package:rsu_mobile/utils/user_session.dart';

import 'token_model.dart';

class ResponseModel {
  int statusCode = -1;
  String statusDescription = "";
  dynamic data ="";

  ResponseModel();
  ResponseModel.named({required this.statusCode, required this.statusDescription, this.data});

  ResponseModel.fromJson(Map<dynamic, dynamic> json) {
    statusCode = (json["success"]??false) ? 200 : 400;
    // statusCode = json["status_description"]=="Success" ? 200 : 400;
    statusDescription = '${json["message"]??""}';
    data = json["data"];
    if(json["token"]!=null) {
      UserSession().saveAccessToken(token: TokenModel.fromString(json['token']??'', expiry: json['token_expiry']));
    }
  }

  @override
  String toString() {
    return 'ResponseModel{statusCode: $statusCode, statusDescription: $statusDescription, data: $data}';
  }
}
