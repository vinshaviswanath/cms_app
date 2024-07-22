import 'package:cms/data/models/fetch_allonsite_model.dart';
import 'package:cms/domain/repositories/fetch_allonsite_repository.dart';
import 'package:flutter/material.dart';

class FetchaAllOnsiteProvider with ChangeNotifier {
  final FetchAllOnsiteRepository repository;
  FetchaAllOnsiteProvider({required this.repository});

  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';

  FetchALLOnsiteDtos? _allonsites;
  FetchALLOnsiteDtos? get allonsites => _allonsites;

  Future<FetchALLOnsiteDtos?> fetchallonsite() async {
    try {
      final fetchallonsites = await repository.fetchallonsite(page, 10);
      _allonsites = fetchallonsites;
      notifyListeners();
      return fetchallonsites;
    } catch (e) {
      statusMessage = 'Error fetching allonsites: $e';

      throw (e);
    }
  }
}
