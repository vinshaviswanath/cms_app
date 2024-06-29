import 'package:cms/domain/entities/fetch_lead_entities.dart';

abstract class FetchLeadRepository {
  Future<List<FetchLeadEntities>> fetchLeads(int page, int pageSize);
}
