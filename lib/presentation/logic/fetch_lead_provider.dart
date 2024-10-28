import 'package:cms/domain/repositories/fetch_lead_repository.dart';
import 'package:flutter/material.dart';

import '../../data/models/data/fetch_enquiry_data.dart';
import '../../data/models/fetch_Enquiry_model.dart';

class FetchLeadProvider with ChangeNotifier {
  final FetchLeadRepository repository;
  FetchLeadProvider({required this.repository});

  int page = 1;
  String statusMessage = '';
  bool _isLoading = false;
  bool get isloading => _isLoading;
  String _SearchQuery = "";
  String get searchQuery => _SearchQuery;
  FetchEnquiryDtos? _leads;
  FetchEnquiryDtos? get leads => _leads;
  String _filter = '';
  String get filter => _filter;
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  List<FetchEnquiryData> get filterdData {
    final viewData = _leads?.data ?? [];
    if (_SearchQuery.isEmpty && _filter.isEmpty) {
      return viewData;
    }
    final query = _SearchQuery.toLowerCase();
    return viewData.where((data) {
      final matchesQuery =
          (data.companyName?.toLowerCase().contains(query) ?? false) ||
              (data.leadStatus?.toLowerCase().contains(query) ?? false) ||
              (data.contactPerson?.toLowerCase().contains(query) ?? false) ||
              (data.createdOn?.toLowerCase().contains(query) ?? false);
      final matchesFilter = _filter.isEmpty ||
          (data.leadStatus?.toLowerCase() == _filter.toLowerCase());

      return matchesQuery && matchesFilter;
    }).toList();
  }

  Future<FetchEnquiryDtos?> fetchLeads() async {
    _isLoading = true;
    notifyListeners();
    try {
      final fetchedlead =
          await repository.fetchlead(page, 300, filter: _filter);
      _leads = fetchedlead;
      notifyListeners();
      return fetchedlead;
    } catch (e) {
      statusMessage = 'Error fetching lead: $e';

      throw (e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    _SearchQuery = query;
    notifyListeners();
  }

  void setFilter(String filter) {
    _filter = filter;
    notifyListeners();
    fetchLeads();
  }

  void updateIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
