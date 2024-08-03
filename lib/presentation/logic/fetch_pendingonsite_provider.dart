import 'package:cms/data/models/fetch_pendingonsite_model.dart';
import 'package:cms/domain/repositories/fetch_pendingonsite_repositories.dart';
import 'package:flutter/material.dart';

class FetchPendingOnsiteProvider with ChangeNotifier {
  final FetchPendingOnsiteRepository repository;
  FetchPendingOnsiteProvider({required this.repository});

  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';

  FetchPendingOnsiteDtos? _onsites;
  FetchPendingOnsiteDtos? get onsites => _onsites;

  Future<FetchPendingOnsiteDtos?> fetchOnsiteRequests() async {
    try {
      final fetchonsites = await repository.fetchOnsiteRequests(page, 10);
      _onsites = fetchonsites;
      notifyListeners();
      return fetchonsites;
    } catch (e) {
      statusMessage = 'Error fetching pendingonsites: $e';

      throw (e);
    }
  }
}
