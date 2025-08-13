import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/models/user_model.dart';


/// Created By: Amjad Jamali Created on 13-Aug-2025
class ProfileScreenController extends GetxController {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  UserModel user = UserModel(name: "Ahmed Khan", role: "DEO", mobile: "0312-12345678", email: "abc@gmail.com", address: "House:123, xyz");

}
