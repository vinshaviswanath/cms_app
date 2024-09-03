import 'package:cms/data/models/fetch_lead_model.dart';

abstract class FetchLeadRepository {
  Future<FetchLeadDtos?> fetchLeads(int page, int pageSize,
      {required String filter});
}
