import 'package:cms/data/models/fetch_support_model.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';
import 'package:flutter/material.dart';

class FetchSupportProvider with ChangeNotifier {
  final FetchSupportRepository repository;

  FetchSupportProvider({required this.repository});
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';

  FetchSupportDtos? _support;
  FetchSupportDtos? get support => _support;

  Future<FetchSupportDtos?> fetchSupports() async {
    try {
      final fetchedSupports = await repository.fetchSupports(page, 15);
      _support = fetchedSupports;

      notifyListeners();

      return fetchedSupports;

      // page++;
      // supports.addAll(fetchedSupports);
      // statusMessage = 'Fetched ${supports.length} supports';
      // if (fetchedSupports.isEmpty) {
      //   hasMore = false;
      // }
    } catch (e) {
      statusMessage = 'Error fetching supports: $e';
      //throw (e);
      // } finally {
      //   isLoading = false;
      //   notifyListeners();
      // }
      throw (e);
    }

    // void resetSupports() {
    //   supports.clear();
    //   page = 1;
    //   hasMore = true;
    //   statusMessage = '';
    //   fetchSupports();
    // }
  }

  // notifyListeners();
}
