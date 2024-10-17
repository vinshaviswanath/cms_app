import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/request/create_enquiry_request.dart';

abstract class CreateEnquiryRepository {
  Future<CreateEnquiryDtos?> CreateEnquiries(
      CreateEnquiryRequest createEnquiryRequest);
}
