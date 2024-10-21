import 'package:cms/data/data_sources/fetch_Enquiry_datasource.dart';
import 'package:cms/data/models/fetch_Enquiry_model.dart';
import 'package:cms/domain/repositories/fetch_Enquiry_repositories.dart';

class FetchEnquiryRepositoryImpl implements FetchEnquiryRepository {
  FetchEnquiryDatasource fetchEnquiryDatasource;
  FetchEnquiryRepositoryImpl(this.fetchEnquiryDatasource);

  @override
  Future<FetchEnquiryDtos?> fetchEnquiry(int page, int pageSize,
      {String? filter}) async {
    try {
      return fetchEnquiryDatasource.fetchEnquiry(page, pageSize);
    } catch (e) {
      throw (e);
    }
  }
}
