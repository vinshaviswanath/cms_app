import 'package:cms/data/data_sources/create_support_datasource.dart';
import 'package:cms/data/models/create_support_model.dart';
import 'package:cms/domain/repositories/create_support_repository.dart';
import 'package:cms/domain/request/create_support_request.dart';

class CreateSupportRepositoryImpl implements CreateSupportRepository {
  CreateSupportDatasource createsupportDatasource;
  CreateSupportRepositoryImpl(this.createsupportDatasource);
  @override
  Future<CreateSupportDtos?> createSupport(
      CreateSupportRequest createSupportRequest) {
    return createsupportDatasource.createSupport(createSupportRequest);
  }
}
