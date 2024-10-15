import 'package:cms/data/models/create_lead_model.dart';
import 'package:cms/domain/request/create_enquiry_request.dart';

abstract class CreateEnquiryRepository {
  Future<CreateLeadDtos?> CreateEnquiry(
      CreateEnquiryRequest createEnquiryRequest);
}
