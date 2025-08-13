
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:get/get.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image/image.dart' as img;
import 'package:rsu_mobile/utils/colors.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:rsu_mobile/utils/log.dart';
import 'package:rsu_mobile/web_services/service_urls.dart';

/*Created By: Amjad Jamali on 05-Aug-2023*/
class CommonCode {



  void showToast({required String message, bool showLong = false}) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: showLong ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: const Color(0xF9454141),
        textColor: Colors.white,
        fontSize: 13.0);
  }

  Future<bool> checkInternetConnection() async {
    var result = await Connectivity().checkConnectivity();
    return result == ConnectivityResult.mobile || result == ConnectivityResult.wifi;
  }

  Future<bool> checkInternetAccess() async {
    try {
      if(await checkInternetConnection()) {
        http.Response response =
        await http.get(Uri.parse("https://www.google.com/"))
            .timeout(const Duration(seconds: 5));
        return response.body.length > 4;
      }
    } catch (_) {}
    return false;
  }

  Future<bool> checkServerConnection() async {
    if(!(await checkInternetConnection())) {
      // showToast(message: kNoInternetMsg);
      return false;
    }
    try {
      http.Response response = (await http.get(Uri.parse(kConnectionCheckURL)).timeout(const Duration(seconds: 5)));
      if(response.statusCode != 200 && (await checkInternetConnection())) {
        CommonCode().showToast(message: "Unable to connect with server");
      }
      return response.statusCode == 200;

    } on TimeoutException catch (_) {
    return  false;
    }
    on Exception catch (_) {
      return false;
    }
  }

  Future<File> compressImage(File file,{int quality=50}) async {
    double sizeKb = (file.lengthSync() / 1000).toPrecision(2);
    CommonCode().showToast(message: 'ImageSize: $sizeKb KB');
    CompressFormat compressFormat = CompressFormat.jpeg;
    try {
      final filePath = file.absolute.path;
      int lastIndex = filePath.lastIndexOf(RegExp(r'.jp'));
      if (lastIndex == -1) {
        lastIndex = filePath.lastIndexOf(RegExp(r'.png'));
        compressFormat = CompressFormat.png;
      }
      final imageSplit = filePath.substring(0, (lastIndex));
      final outPath = "${imageSplit}_out${filePath.substring(lastIndex)}";
      XFile? compressedImage = await FlutterImageCompress.compressAndGetFile(
          filePath, outPath,
          quality: quality, format: compressFormat);

      if (compressedImage != null && File(compressedImage.path).existsSync()) {
        int length = await compressedImage.length();
        double sizeKb = ( length/ 1000).toPrecision(2);
        CommonCode().showToast(message: 'ImageSize: $sizeKb KB');
        return File(compressedImage.path);
      } else {
        return file;
      }
    } catch (e) {
      return file;
    }
  }

  //Convert bytes to image from bytes list
  Future<ui.Image> loadImage(Uint8List img) async {
    return decodeImageFromList(img);
  }

  Future<List<int>> writeTextOnImage({required Uint8List imageBytes,required String text,required String extension}) async {
    try {
      ui.Image image = await loadImage(imageBytes);
      ui.PictureRecorder recorder = ui.PictureRecorder();
      Canvas canvas = Canvas(recorder);
      canvas.drawImage(image, Offset.zero, Paint());
      final containerRect = Rect.fromLTRB(0, image.height.toDouble() -220, image.width.toDouble(), image.height.toDouble());

      final containerPaint = Paint()..color = kBlack45Color;
      canvas.drawRect(containerRect, containerPaint);
      double fontSize = 36;

      final textSpan = TextSpan(
        text: text,
        style: TextStyle(
          color: kWhiteColor,
          height: 1.5,
          fontSize: fontSize,
        ),
      );


      final textPainter = TextPainter(
          text: textSpan,
          textScaler: TextScaler.noScaling,
          textDirection: TextDirection.ltr,
          textWidthBasis: TextWidthBasis.parent
      );
      textPainter.layout();
      final textOffsetY = image.height - textPainter.height-24;
      final textOffsetX = fontSize;
      textPainter.paint(canvas, Offset(textOffsetX, textOffsetY));

      ui.Picture picture = recorder.endRecording();

      ui.Image processedImg = await picture.toImage(image.width, image.height);
      ByteData? data =await processedImg.toByteData();
      if(data == null) return Uint8List(0);
      img.Image finalImage = img.Image.fromBytes(width: image.width,height: image.height,bytes: data.buffer);
      List<int> encodedImg;
      if(extension=='png'){
        encodedImg = img.encodePng(finalImage);
      } else {
        encodedImg = img.encodeJpg(finalImage);
      }
      return encodedImg;
    } catch(e, s) {
      //todo remove this log
      Log.debug("----------------------->$e $s",tag: "writeTextOnImage");
      return [];
    }
  }

}
