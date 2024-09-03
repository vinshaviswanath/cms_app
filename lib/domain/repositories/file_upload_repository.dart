import '../../data/models/fileupload_model.dart';

abstract class FileUploadRepository {
  Future<FileuploadDtos?> uploadFile({
    required String appName,
    required String fileType,
    required int refId,
    required file,
    required fileids,
  });
}
