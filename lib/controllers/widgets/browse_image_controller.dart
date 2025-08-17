/// Created By: Amjad Jamali Created on 13-Aug-2025

import 'package:get/get.dart';
import 'package:rsu_mobile/models/response_model.dart';
import 'package:rsu_mobile/utils/log.dart';
import '../../models/image_model.dart';
import '../../utils/common_code.dart';
import '../../utils/user_session.dart';

class BrowseImageController {

  RxString errorMessage=''.obs;
  String title;
  int maxLength;
  int minLength;
  String? hint;
  RxList<ImageModel> urls=RxList();
  RxList<ImageModel> deletedUrls = RxList();

  bool mandatory;

  BrowseImageController({required this.title, this.mandatory=true, this.maxLength=8, this.minLength=4, this.hint});

  bool validate(){
    if(mandatory && urls.isEmpty){
      errorMessage.value = "$title is Required!";
    } else if(mandatory && urls.length < minLength){
      errorMessage.value = "Minimum $minLength Attachment${minLength == 1?' is': 's are'} Required!";
    } else {
      UserSession.isDataChanged.value = true;
      errorMessage.value = "";
    }
    return errorMessage.isEmpty;
  }

  Future<List<String>> onDeleteImages() async {
    try {
      List<String> ids = [];
      for (ImageModel imageModel in deletedUrls) {
        if (imageModel.filePath.isURL || imageModel.imageId.isNotEmpty) {
          String result = await deleteFile(imageModel: imageModel);
          if (result == "Success") {
            ids.add(imageModel.imageId);
            CommonCode().showToast(message: "Image Deleted");
          } else{
            CommonCode().showToast(message: result);
          }
        }
      }
      return ids;
    } catch(e) {
      Log.debug("Caught exception in this code ($e)", tag: "On Delete Images");
      return [];
    }
  }

  Future<String> deleteFile({required ImageModel imageModel}) async {
    ResponseModel responseModel = ResponseModel();
    // int result = await ImagesFloorService().deleteImageById(imageModel.id);
    // if (result > 0) {
    //   if (imageModel.imageData.isEmpty && imageModel.filePath.isNotEmpty) {
    //     File tempFile2 = File(imageModel.filePath);
    //     List<int> imageBytes2 = await tempFile2.readAsBytes();
    //     imageModel.imageData = base64Encode(imageBytes2);
    //   }
    //   imageModel.deletedAt = DateTime.now().toString();
    //   imageModel.deletedBy = UserSession.userModel.value.id;
    //   responseModel.statusDescription = "Success";
    // }
    return responseModel.statusDescription;
  }

}
