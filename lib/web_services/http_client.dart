import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rsu_mobile/models/response_model.dart';
import 'package:rsu_mobile/models/token_model.dart';
import 'package:rsu_mobile/ui/widgets/custom_dialogs.dart';
import 'package:rsu_mobile/ui/widgets/custom_progress_dialog.dart';
import 'package:rsu_mobile/utils/common_code.dart';
import 'package:rsu_mobile/utils/constants.dart';
import 'package:rsu_mobile/utils/dummy_data.dart';
import 'package:rsu_mobile/utils/user_session.dart';
import 'package:http_parser/http_parser.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class HTTPClient{

  static const int _requestTimeOut = 300;
  static final HTTPClient _instance = HTTPClient._internal();

  HTTPClient._internal();

  factory HTTPClient() {
    return _instance;
  }


  Future<ResponseModel> postRequest({required String url, dynamic requestBody, bool requireToken = true}) async {
    if(!(await CommonCode().checkInternetConnection())){
      return Future.value(ResponseModel.named(statusCode:602, statusDescription:kNoInternetMsg, data:kNoInternetMsg));
    }
    log('POST───────────────────URL> $url\n$requestBody');

    try {
      http.Response response = await http.post(Uri.parse(url),
        body:  requestBody,
        headers: requireToken ? await _getHeaders() :null,
      ).timeout(const Duration(seconds: _requestTimeOut));

      // log('POST───────────────────Request.body> $requestBody');
      log('POST───────────────────Response.body> $url\n${response.body}');
      ResponseModel responseModel = ResponseModel();
      dynamic data = jsonDecode(response.body);
      if(data is Map){
        if(data.containsKey("data")){
          responseModel = ResponseModel.fromJson(data);
        }else if(!data.containsKey("data")){
          responseModel = ResponseModel.fromJson({"status_code": response.statusCode, "message":data.containsKey("message") ?data["message"]:data.containsKey("status_description")?data['status_description'] : response.statusCode == 200 ? response.reasonPhrase ?? "":jsonEncode(data).length >100?jsonEncode(data).substring(0,100):jsonEncode(data), "data":data});
        }else{
          responseModel = ResponseModel.fromJson(data);
        }
      }else{
        responseModel = ResponseModel.fromJson(data);
      }
      return responseModel;
    } on TimeoutException {
      return Future.value(ResponseModel.named(statusCode: 408, statusDescription: "Request TimeOut", data: kPoorInternetConnection));
    } on SocketException {
      return Future.value(ResponseModel.named(statusCode: 400, statusDescription: "Bad Request", data: kNetworkError));
    } catch (e) {
      if(!(await CommonCode().checkInternetAccess())){
        return Future.value(ResponseModel.named(statusCode:602, statusDescription:kPoorInternetConnection, data:kPoorInternetConnection));
      }
      return Future.value(ResponseModel.named(statusCode:500, statusDescription:kServiceError, data: kServiceError));
    }
  }


  Future<ResponseModel> getRequest({required String url, Map<String, String> params =const{}, bool requireToken = true}) async {
    if(params.isNotEmpty){
      log('───────────────────Get> $params');
      url ='$url?';
      for(MapEntry<String, String> p in params.entries){
        url = '$url${p.key}=${p.value}&';
      }
      url = url.substring(0,url.length-1);
    }

    try {
      if(!(await CommonCode().checkInternetConnection())){
        return Future.value(ResponseModel.named(statusCode:602, statusDescription:kNoInternetMsg, data:kNoInternetMsg));
      }
      http.Response response = await http.get(Uri.parse(url), headers: requireToken ?  await _getHeaders(): null).timeout(const Duration(seconds: _requestTimeOut));
      log('───────────────────Get> $url\n${response.body}');
      ResponseModel responseModel = ResponseModel();

      dynamic data = jsonDecode(response.body);
      if(data is Map){
        if(data.containsKey("data")){
          responseModel = ResponseModel.fromJson(data);
        }else if(!data.containsKey("data")){
          responseModel = ResponseModel.fromJson({"status_code": response.statusCode, "message":data.containsKey("message") ?data["message"]:response.statusCode == 200 ? response.reasonPhrase ?? "":jsonEncode(data).length >100?jsonEncode(data).substring(0,100):jsonEncode(data) , "data":data});
        }else{
          responseModel = ResponseModel.fromJson(data);
        }
      }else{
        responseModel = ResponseModel.fromJson(data);
      }
      return responseModel;
    } on TimeoutException {
      return Future.value(ResponseModel.named(statusCode: 408, statusDescription: "Request TimeOut", data: kPoorInternetConnection));
    } on SocketException {
      return Future.value(ResponseModel.named(statusCode: 400, statusDescription: "Bad Request", data: kNetworkError));
    } catch (e) {
      if(!(await CommonCode().checkInternetAccess())){
        return Future.value(ResponseModel.named(statusCode:602, statusDescription:kPoorInternetConnection, data:kPoorInternetConnection));
      }
      return Future.value(ResponseModel.named(statusCode:500, statusDescription:kServiceError, data: kServiceError));
    }
  }


  Future<ResponseModel> postMultipartRequest({required String url, Map<String, String> fields =const{}, Map<String, String> files =const{}}) async {
    if(!(await CommonCode().checkInternetConnection())){
      return Future.value(ResponseModel.named(statusCode:602, statusDescription:kNoInternetMsg, data:kNoInternetMsg));
    }
    try {
      Map<String, String> customHeader = await _getHeaders();
      // customHeader['Connection'] = 'keep-alive';
      // customHeader['Accept'] = 'application/json';
      // customHeader['Content-Type'] = 'multipart/form-data';
      http.MultipartRequest request = http.MultipartRequest('POST', Uri.parse(url));

      request.headers.addAll(customHeader);
      request.fields.addAll(fields);

      for(MapEntry<String, String> file in files.entries){
        String type = file.value.substring(file.value.lastIndexOf('.')+1);
        String name = file.value.substring(file.value.lastIndexOf('/')+1);

        // if (file.value.startsWith("http")) {
        //   String path = await CommonCode().saveImage(url: file.value);
        //   request.files.add(await http.MultipartFile.fromPath(
        //     file.key, path,
        //     filename: name,
        //     contentType: MediaType('image', type),
        //   ));
        // } else{
        //   request.files.add(await http.MultipartFile.fromPath(
        //     file.key, file.value,
        //     filename: name,
        //     contentType: MediaType('image', type),
        //   ));
        // }
      // }
        request.files.add(await http.MultipartFile.fromPath(
          file.key, file.value,
          filename: name,
          contentType: MediaType('image', type),
        ));
      }
      log('Multipart────────────────────url> $url');
      log('Multipart────────────────────files> $files');
      log('Multipart────────────────────fields> $fields');

      http.StreamedResponse streamedResponse=await request.send();
      http.Response httpResponse=await http.Response.fromStream(streamedResponse);

      log('Multipart────────────────────Response.body> ${httpResponse.body}');
      ResponseModel response=ResponseModel.fromJson(jsonDecode(httpResponse.body));
      return Future.value(response);

    } on TimeoutException {
      log('Exception────────────────────> ');
      return Future.value(ResponseModel.named(statusCode: 408, statusDescription: "Request TimeOut", data: "Request TimeOut"));
    } on SocketException {
      log('Exception────────────────────> e');
      return Future.value(ResponseModel.named(statusCode: 400, statusDescription: "Bad Request", data: "Bad Request"));
    } catch (e) {
      log('Exception────────────────────> $e');
      if(!(await CommonCode().checkInternetAccess())){
        return Future.value(ResponseModel.named(statusCode:602, statusDescription:kPoorInternetConnection, data:kPoorInternetConnection));
      }
      return Future.value(ResponseModel.named(statusCode:500, statusDescription:kServiceError, data: kServiceError));
    }
  }


  /*Future<ResponseModel> deleteRequest({required String url, Map<String, String> params =const{}, bool requireToken = true}) async {

    if(params.isNotEmpty){
      log('───────────────────Get> $params');
      url ='$url?';
      for(MapEntry<String, String> p in params.entries){
        url = '$url${p.key}=${p.value}&';
      }
      url = url.substring(0,url.length-1);
    }

    try {
      if(!(await CommonCode().checkInternetConnection())){
        return Future.value(ResponseModel.named(statusCode:602, statusDescription:kNoInternetMsg, data:kNoInternetMsg));
      }

      http.Response response = await http.delete(Uri.parse(url), headers: requireToken ?  await _getHeaders(): null);
      log('───────────────────Delete> $url\n${response.body}');

      ResponseModel responseModel = ResponseModel.fromJson(response.body is Map ?response.body : jsonDecode(response.body));
      return responseModel;
    } on TimeoutException {
      return Future.value(ResponseModel.named(statusCode: 408, statusDescription: "Request TimeOut", data: kPoorInternetConnection));
    } on SocketException {
      return Future.value(ResponseModel.named(statusCode: 400, statusDescription: "Bad Request", data: kNetworkError));
    } catch (e) {
      if(!(await CommonCode().checkInternetAccess())){
        return Future.value(ResponseModel.named(statusCode:602, statusDescription:kPoorInternetConnection, data:kPoorInternetConnection));
      }
      return Future.value(ResponseModel.named(statusCode:500, statusDescription:kServiceError, data: kServiceError));
    }
  }*/
}

Future<Map<String, String>> _getHeaders() async {

  TokenModel? token = await UserSession().getAccessToken();
  // String csrfToken = await UserSession().getCSRFToken();
  // String authToken = await UserSession().getAuthToken();
  // String cookie = await UserSession().getCookies();

//   if(url.endsWith('login')){
//     if(csrfToken.isNotEmpty && authToken.isNotEmpty){
//       return {'Authorization': 'Bearer $authToken',
//         'platform': 'mobile-app',
//         'XSRF-TOKEN': csrfToken,
//         'Cookie': cookie,
//       };
//     }
//   }else if(url.endsWith('register') || url.endsWith('forgotPassword') || url.endsWith('verifyOTP') || url.endsWith('updatePassword')){
//     if(csrfToken.isNotEmpty && authToken.isNotEmpty){
//       return {'Authorization': 'Bearer $authToken',
//         'XSRF-TOKEN': csrfToken,
//         'Cookie': cookie,
//         'secret_id': '1234567890',
//         'secret_key': 'abc123',
//       };
//     }
//   }else
  if(token.isExpired) {
    ProgressDialog().dismissDialog();
    if(!DummyData.debugMode){
     CustomDialogs().showDialog('Session Expired', 'Your session has been expired, please login again.', DialogType.info, onOkBtnPressed: (){
        Get.offAllNamed(kLoginScreenRoute);
    });
    }
    // return ;
  } else {
    return {
      'Authorization': 'Bearer ${token.accessToken}',
      'Content-Type':'application/json'
    };
//   }else{
//     return {
//       'XSRF-TOKEN': csrfToken,
//       'Cookie': cookie,
//       'Content-Type':'application/json'
//     };
  }
  return {};
}



