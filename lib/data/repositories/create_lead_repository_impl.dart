import 'package:cms/data/data_sources/create_lead_datasource.dart';
import 'package:cms/data/models/create_lead_model.dart';
import 'package:cms/domain/repositories/create_lead_repository.dart';
import 'package:cms/domain/request/create_lead_request.dart';

class CreateLeadRepositoryImpl implements CreateLeadRepository {
  CreateLeadDatasource createLeadDatasource;
  CreateLeadRepositoryImpl(this.createLeadDatasource);
  @override
  Future<CreateLeadDtos?> Createlead(CreateLeadRequest createLeadRequest) {
    return createLeadDatasource.Createlead(createLeadRequest);
  }
}
