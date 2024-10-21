import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/request/create_leads_request.dart';

abstract class CreateLeadRepository {
  Future<CreateEnquiryDtos?> createlead(CreateLeadRequest createleadrequest);
}
