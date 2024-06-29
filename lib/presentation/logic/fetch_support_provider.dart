import 'package:cms/core/injection_container.dart';
import 'package:cms/data/data_sources/fetch_support_datasource.dart';
import 'package:cms/data/models/fetch_support_model.dart';
import 'package:cms/domain/entities/fetch_support_entities.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FetchSupportProvider with ChangeNotifier {
  final FetchSupportRepository repository;
  FetchSupportProvider({required this.repository});

  final FetchSupportDatasource apiService = FetchSupportDatasourceimpl(
    client: sl<http.Client>(),
  );
  List<FetchSupportEntities> supports = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';

  Future<FetchSupportDtos?> fetchSupports() async {
    isLoading = true;
    statusMessage = 'Loading...';
    notifyListeners();

    try {
      final fetchedSupports = await apiService.fetchSupports(page, 100);
      page++;
      supports.addAll(fetchedSupports);
      statusMessage = 'Fetched ${supports.length} supports';
      if (fetchedSupports.length < 10) {
        hasMore = false;
      }
    } catch (e) {
      statusMessage = 'Error fetching supports: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return null;
  }

  void resetSupports() {
    supports.clear();
    page = 1;
    hasMore = true;
    statusMessage = '';
    notifyListeners();
    fetchSupports();
  }
}
