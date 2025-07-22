import 'dart:convert';

import 'package:cms/data/models/fileupload_model.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/contants.dart';

abstract class FileUploadDatsource {
  Future<FileuploadDtos?> uploadFile({
    required String appName,
    required String fileType,
    required int refId,
    required file,
    required fileids,
  });
}

class FileUploadDatsourceimpl implements FileUploadDatsource {
  final http.Client client;
  FileUploadDatsourceimpl({required this.client});

  final Dio _dio = Dio();

  Future<FileuploadDtos?> uploadFile({
    required String appName,
    required String fileType,
    required int refId,
    required file,
    required fileids,
  }) async {
    try {
      // print("Preparing to upload file: ${file.path}");
      FormData formData = FormData.fromMap({
        'AppName': appName,
        'FileType': fileType,
        'RefID': refId,
        'file': await MultipartFile.fromFile(file.path,
            filename: file.path.split('/').last),
        'FileLists': fileids
      });
      //  print("FormData prepared: $formData");

      Response response = await _dio.post(
        '${Urls.fileuploadUrl}',
        data: formData,
      );
      //  print(
      //   "Response received: ${response.statusCode} ${response.statusMessage}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.data);
        final FileuploadDtos fileuploadDtos =
            FileuploadDtos.fromJson(jsonResponse);
        //  print("File upload successful: ${fileuploadDtos.toJson()}");

        return fileuploadDtos;
      } else {
        //  print("Failed to upload file: ${response.statusMessage}");
        return null;
      }
    } catch (e) {
      // print("Error uploading file: $e");
      return null;
    }
  }
}
