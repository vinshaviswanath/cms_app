import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/domain/entities/fetch_lead_entities.dart';
import 'package:cms/domain/repositories/fetch_lead_repositories.dart';

class FetchLeadRepositoryImpl implements FetchLeadRepository {
  FetchLeadDatasource fetchLeadDatasource;
  FetchLeadRepositoryImpl(this.fetchLeadDatasource);

  @override
  Future<List<FetchLeadEntities>> fetchLeads(int page, int pageSize) {
    return fetchLeadDatasource.fetchLeads(page, pageSize);
  }
}
