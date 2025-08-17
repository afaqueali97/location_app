import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';

import '../local_db/entities/school/image_entity.dart';

/// Created By: Amjad Jamali Created on 13-Aug-2025
class ImageModel {
   int? id; // for database primary key
   int? ascId;
   String imageId = '';
   String filePath='';
   String name='';
   String createdAt='';
   String createdBy = '';
   String mediaType = '';
   String imageData = '';
   String deletedAt = '';
   String deletedBy = '';
   bool isSynced = false;

  ImageModel({
    this.id,
    this.ascId,
    this.imageId = '',
    required this.filePath,
    this.createdAt = '',
    this.name = '',
    this.mediaType = '',
    this.createdBy = '',
    this.imageData = '',
    this.isSynced = false,
  });

  ImageModel.empty();

   ImageModel copyWith({
     int? id,
     int? ascId,
     String? imageId,
     String? filePath,
     String? name,
     String? createdAt,
     String? createdBy,
     String? mediaType,
     String? imageData,
   }) {
     return ImageModel(
       id: id ?? this.id,
       ascId: ascId ?? this.ascId,
        imageId: imageId ?? this.imageId,
       filePath: filePath ?? this.filePath,
       name: name ?? this.name,
       createdAt: createdAt ?? this.createdAt,
       createdBy: createdBy ?? this.createdBy,
       mediaType: mediaType ?? this.mediaType,
       imageData: imageData ?? this.imageData,
     );
   }

  ImageModel.fromJson(Map<String, dynamic> json):
    id = json['id']?? -1,
    ascId = json['asc_id'] ?? -1,
    filePath = json['file_path'] ?? '',
    createdAt = json['created_at'] ??'',
    mediaType = json['media_type'] ?? '',
    name = json['file_name'] ??'',
    isSynced = true;


  Map<String, String> toJson(){
    return {
      'id': id?.toString() ?? '',
      'asc_id': ascId?.toString() ?? '',
      'image_id': imageId,
      'file_name': name,
      'created_at': createdAt,
      'media_type': mediaType,
      'created_by': createdBy,
      'file_path':filePath,
      'imageData': imageData,
    };
  }


  Uint8List get imageEncoded {
    if(imageData.isNotEmpty) {
      // File file = File(filePath);
      return const Base64Decoder().convert(filePath);
      // return uint8list;
    }else{
      return Uint8List(0);
    }
  }

  Future<String> get getFilePath async {
    try {
      final tempDir = await getTemporaryDirectory();
      File file = await File('${tempDir.path}$name').create();
      file.writeAsBytesSync(imageEncoded);
      return file.path;
    }catch(e) {
      //todo remove this
      // Log.debug("------------------$e",tag: "getFilePath");
      return '';
    }
  }
   Future<String> saveImageToFile(String name, String imageEncoded) async {
     try {

       Directory appDocDirectory = await getApplicationDocumentsDirectory();

       String filePath = '${appDocDirectory.path}/dir';

       // Convert base64 string to Uint8List
       Uint8List imageBytes = base64Decode(imageEncoded);

       // Write bytes to file
       File file = File(filePath);
       if(file.existsSync() && file.path.isNotEmpty) {
         file.writeAsBytes(imageBytes);
       } else{
         file = await File(filePath).create(recursive: true);
         file.writeAsBytes(imageBytes);
       }
       return filePath;
     } catch (e) {
       //todo remove this
       // Log.debug("------------ Error saving image: $e",tag: "saveImageToFile");
       return '';
     }
   }

   String toFloor() {
     Map<String, dynamic> file = <String, dynamic>{
        'id': id?.toString() ?? '',
       'image_id': imageId,
       'asc_id': ascId,
       'path': filePath,
       'imageData': imageData,
       'createdBy': createdBy,
       'name': name,
       'mediaType': mediaType,
       'createdAt': createdAt,
     };
     try{
       return jsonEncode(file);
     } catch(_) {
       return '';
     }
   }

   // Convert from an entity to a model
   ImageModel.fromFloor(String image) {
     Map<String, dynamic> data = jsonDecode(image);
      id = int.tryParse(data['id'] ?? '-1');
     imageId= data['imageId'] ??'';
     ascId= data['asc_id']??-1;
     filePath= data['path'] ?? '';
     imageData= data['imageData'] ??'';
     createdBy= data['createdBy'] ??'';
     name= data['name'] ??'';
     mediaType= data['mediaType'] ??"";
     createdAt= data['createdAt'] ??'';

   }

   // Convert from an entity to a model
   ImageModel.fromEntity(ImageEntity entity)  {
     id= entity.id;
     ascId = entity.ascId;
     imageId = entity.imageId;
     filePath=  entity.path;
     imageData= entity.imageData;
     createdBy=entity.createdBy;
     name= entity.name;
     mediaType= entity.mediaType;
     createdAt= entity.createdAt;

   }


   ImageEntity toEntity() {
     return ImageEntity(
       id: id ,
       imageId: imageId,
       ascId: ascId,
       path: filePath,
       imageData: imageData,
       createdBy: createdBy,
       name: name,
       mediaType: mediaType,
       createdAt: createdAt,
     );
   }

  @override
  String toString() {
    return filePath;
  }

}