import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/token_model.dart';
import 'package:rsu_mobile/models/user_model.dart';
import 'constants.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class UserSession {

  static final RxBool isDataChanged = RxBool(false);
  static final Rx<UserModel> userModel = UserModel().obs;
  // static Rx<Offset> backButtonPosition = Offset(12, Get.height*0.8).obs;
  static RxInt backButtonTransparency = (0xCC).obs;
  static const String keyAllDataSynced = "AllDataSynced";

  static final UserSession _instance = UserSession._internal();
  UserSession._internal();
  factory UserSession() {
    return _instance;
  }

  Future<bool> createSession({required UserModel user}) async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    userModel.value = user;
    await storage.write(key: 'USER_DATA', value: jsonEncode(userModel.value.toJsonForOffline()));
    return true;
  }

  Future<bool> isUserLoggedIn() async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    final value = await storage.read(key: 'USER_DATA');
    userModel.value = UserModel.fromJson(jsonDecode(value ?? "{}"));
    return userModel.value.email.isNotEmpty && userModel.value.isRemembered;
  }

  Future<bool> logoutSession() async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();

    await storage.delete(key: 'USER_DATA');
    await storage.delete(key: 'access_token');
    userModel.value = UserModel();

    Get.offAllNamed(kLoginScreenRoute);
    return true;
  }

  Future<void> saveAccessToken({required TokenModel token}) async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    await storage.write(key: 'access_token', value: jsonEncode(token.forSession()));
  }

  Future<TokenModel> getAccessToken() async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    final value = await storage.read(key: 'access_token');
    final TokenModel token = TokenModel.fromSession(jsonDecode(value ?? '{}'));
    return token;
  }

  
  Future<void> saveDataSyncStatus({required String key, required bool value}) async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    await storage.write(key: key, value: value.toString());
  }

  Future<bool> getDataSyncStatus({required String key}) async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    final value = await storage.read(key: key);
    return value == 'true';
  }

  Future<bool> setFirstTimeSyncStatus({required bool value}) async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    await storage .write(key: 'FirstTimeDataSync', value: value.toString());
    return value;
  }

  Future<bool> checkFirstTimeSyncStatus() async {
    const FlutterSecureStorage storage =  FlutterSecureStorage();
    final value = await storage.read(key: 'FirstTimeDataSync');
    if(value == null) return true;
    return value == 'true';
  }

}
