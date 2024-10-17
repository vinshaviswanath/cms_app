import 'package:cms/data/data_sources/create_enquiry_datasource.dart';
import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/repositories/create_enquiry_repository.dart';
import 'package:cms/domain/request/create_enquiry_request.dart';

class CreateEnquiryRepositoryImpl implements CreateEnquiryRepository {
  CreateEnquiryDatasource createEnquiryDatasource;
  CreateEnquiryRepositoryImpl(this.createEnquiryDatasource);
  @override
  Future<CreateEnquiryDtos?> CreateEnquiries(
      CreateEnquiryRequest createEnquiryRequest) {
    return createEnquiryDatasource.CreateEnquiry(createEnquiryRequest);
  }
}
