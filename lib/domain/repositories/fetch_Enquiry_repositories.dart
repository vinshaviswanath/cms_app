import 'package:cms/data/models/fetch_Enquiry_model.dart';

abstract class FetchEnquiryRepository {
  Future<FetchEnquiryDtos?> fetchEnquiry(int page, int pageSize,
      {required String filter});
}
