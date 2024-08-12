import 'package:cms/domain/repositories/file_upload_repository.dart';
import 'package:flutter/material.dart';

import '../../data/models/fileupload_model.dart';

class FileUploadProvider extends ChangeNotifier {
  final FileUploadRepository repository;
  FileUploadProvider({required this.repository});
  Future<FileuploadDtos?> uploadFile({
    required String appName,
    required String fileType,
    required int refId,
    required file,
  }) async {
    try {
      final response = await repository.uploadFile(
          appName: appName, fileType: fileType, refId: refId, file: file);
      notifyListeners();
      return response;
    } catch (e) {
      print("error uploading file");
      throw (e);
    }
  }
}
