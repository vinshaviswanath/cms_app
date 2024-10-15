import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/data/models/fetch_lead_model.dart';
import 'package:cms/domain/repositories/fetch_lead_repositories.dart';

class FetchLeadRepositoryImpl implements FetchLeadRepository {
  FetchLeadDatasource fetchLeadDatasource;
  FetchLeadRepositoryImpl(this.fetchLeadDatasource);

  @override
  Future<FetchLeadDtos?> fetchLeads(int page, int pageSize,
      {String? filter}) async {
    try {
      return fetchLeadDatasource.fetchLeads(page, pageSize);
    } catch (e) {
      throw (e);
    }
  }
}
