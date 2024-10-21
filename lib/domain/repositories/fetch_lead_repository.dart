import '../../data/models/fetch_Enquiry_model.dart';

abstract class FetchLeadRepository {
  Future<FetchEnquiryDtos?> fetchlead(int page, int pageSize,
      {required String filter});
}
