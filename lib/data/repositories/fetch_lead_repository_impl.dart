import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/data/models/fetch_Enquiry_model.dart';

import '../../domain/repositories/fetch_lead_repository.dart';

class FetchLeadRepositoryImpl implements FetchLeadRepository {
  FetchLeadDatasource fetchLeadDatasource;
  FetchLeadRepositoryImpl(this.fetchLeadDatasource);
  @override
  Future<FetchEnquiryDtos?> fetchlead(int page, int pageSize,
      {required String filter}) async {
    try {
      return fetchLeadDatasource.fetchlead(page, pageSize);
    } catch (e) {
      throw (e);
    }
  }
}
