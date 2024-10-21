import 'package:cms/data/data_sources/create_lead_datasource.dart';
import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/repositories/create_lead_repository.dart';
import 'package:cms/domain/request/create_leads_request.dart';

class CreateLeadeRepositoryImpl implements CreateLeadRepository {
  CreateLeadDatasource createLeadDatasource;
  CreateLeadeRepositoryImpl(this.createLeadDatasource);
  @override
  Future<CreateEnquiryDtos?> createlead(CreateLeadRequest createleadrequest) {
    return createLeadDatasource.createlead(createleadrequest);
  }
}
