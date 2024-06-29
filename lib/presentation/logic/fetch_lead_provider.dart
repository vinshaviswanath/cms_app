import 'package:cms/core/injection_container.dart';
import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/data/models/fetch_lead_model.dart';
import 'package:cms/domain/entities/fetch_lead_entities.dart';
import 'package:cms/domain/repositories/fetch_lead_repositories.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class FetchLeadProvider with ChangeNotifier {
  final FetchLeadRepository repository;
  FetchLeadProvider({required this.repository});

  final FetchLeadDatasource apiService = FetchLeadDatasourceimpl(
    client: sl<http.Client>(),
  );
  List<FetchLeadEntities> leads = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';

  Future<FetchLeadDtos?> fetchLeads() async {
    isLoading = true;
    statusMessage = 'Loading...';
    notifyListeners();

    try {
      final fetchedLeads = await apiService.fetchLeads(page, 100);
      print('Fetched leads: $fetchedLeads');
      page++;
      leads.addAll(fetchedLeads);
      statusMessage = 'Fetched ${leads.length} leads';
      if (fetchedLeads.length < 100) {
        hasMore = false;
      }
    } catch (e) {
      statusMessage = 'Error fetching leads: $e';
      print(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return null;
  }

  void resetLeads() {
    leads.clear();
    page = 1;
    hasMore = true;
    statusMessage = '';
    notifyListeners();
    fetchLeads();
  }
}
