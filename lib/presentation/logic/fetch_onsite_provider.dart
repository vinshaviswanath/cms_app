import 'package:cms/core/injection_container.dart';
import 'package:cms/data/data_sources/fetch_onsite_datasource.dart';
import 'package:cms/data/models/fetching_onsite_model.dart';
import 'package:cms/domain/entities/fetch_onsite_entities.dart';
import 'package:cms/domain/repositories/fetch_onsite_repositories.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FetchOnsiteProvider with ChangeNotifier {
  final FetchOnsiteRepository repository;
  FetchOnsiteProvider({required this.repository});

  final FetchOnsiteDatasource apiService = FetchOnsiteDatasourceImpl(
    client: sl<http.Client>(),
  );
  List<FetchOnsiteEntities> onsites = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';

  Future<FetchOnsiteDtos?> fetchOnsiteRequests() async {
    isLoading = true;
    statusMessage = 'Loading...';
    notifyListeners();
    try {
      final fetchonsites = await apiService.fetchOnsiteRequests(page, 100);
      page++;
      onsites.addAll(fetchonsites);
      statusMessage = 'Fetched ${onsites.length} leads';
      if (fetchonsites.length < 100) {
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

  void resetOnsites() {
    onsites.clear();
    page = 1;
    hasMore = true;
    statusMessage = '';
    notifyListeners();
    fetchOnsiteRequests();
  }
}
