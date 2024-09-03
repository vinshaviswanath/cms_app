import 'package:cms/data/data_sources/file_upload_datasource.dart';
import 'package:cms/data/models/fileupload_model.dart';

import '../../domain/repositories/file_upload_repository.dart';

class FileUploadRepositoryImpl implements FileUploadRepository {
  final FileUploadDatsource datsource;
  FileUploadRepositoryImpl(this.datsource);

  @override
  Future<FileuploadDtos?> uploadFile(
      {required String appName,
      required String fileType,
      required int refId,
      required file,
      required fileids}) async {
    try {
      return datsource.uploadFile(
          appName: appName,
          fileType: fileType,
          refId: refId,
          file: file,
          fileids: fileids);
    } catch (e) {
      throw (e);
    }
  }
}
