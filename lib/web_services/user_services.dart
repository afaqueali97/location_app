
import 'package:rsu_mobile/models/response_model.dart';
import 'package:rsu_mobile/models/user_model.dart';
import 'package:rsu_mobile/utils/common_code.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/log.dart';

import 'http_client.dart';
import 'service_urls.dart';

class UserService{

  static final UserService _instance = UserService._internal();
  UserService._internal(){
    _httpClient = HTTPClient();
  }
  factory UserService()=>_instance;

  late HTTPClient _httpClient;


  Future<UserModel> loginUser({required String username, required String password}) async {
    UserModel user = UserModel();
    if(DummyData.debugMode) {
      user = DummyData().loginUser(username: username, password: password);
      if(user.isEmpty) user.responseMessage = 'Invalid Username or Password!';
      return user;
    }
    try {
     ResponseModel responseModel = await _httpClient.postRequest(url: kLoginURL, requestBody: {'email':username, 'password':password}, requireToken: false);
      if(responseModel.statusCode == 200 && responseModel.data != null){
        user = UserModel.fromJson(responseModel.data);
        CommonCode().showToast(message: responseModel.statusDescription);
      } else if(DummyData.debugMode) {
          user = DummyData().loginUser(username: username, password: password);
          if(user.isEmpty) user.responseMessage = 'Invalid Username or Password!';
      } else {
        user.responseMessage = responseModel.statusDescription;
      }
    } on Exception catch (e) {
      Log.debug(e.toString(), tag: "loginUser");
    }
    return user;
  }


}