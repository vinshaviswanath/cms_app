import 'package:cms/core/injection_container.dart';
import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/data/models/fetch_lead_model.dart';
import 'package:cms/domain/entities/fetch_lead_entities.dart';
import 'package:cms/domain/repositories/fetch_lead_repositories.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FetchLeadProvider with ChangeNotifier {
  final FetchLeadRepository repository;
  FetchLeadProvider({required this.repository});

  final FetchLeadDatasource apiService = FetchLeadDatasourceimpl(
    client: sl<http.Client>(),
  );

  List<FetchLeadEntities> allLeads = [];
  List<FetchLeadEntities> leads = [];
  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';
  String? filterStatus;
  DateTimeRange? filterDateRange;

  Future<FetchLeadDtos?> fetchLeads() async {
    isLoading = true;
    statusMessage = 'Loading...';
    notifyListeners();

    try {
      final fetchedLeads = await apiService.fetchLeads(page, 10);
      page++;
      allLeads.addAll(fetchedLeads);
      _applyFilters();
      statusMessage = 'Fetched ${allLeads.length} leads';
      if (fetchedLeads.isEmpty) {
        hasMore = false;
      }
    } catch (e) {
      statusMessage = 'Error fetching leads: $e';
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

    fetchLeads();
  }

  void setFilterStatus(String? status) {
    filterStatus = status;
    _applyFilters();
  }

  void setFilterDateRange(DateTimeRange? dateRange) {
    filterDateRange = dateRange;
    _applyFilters();
  }

  void _applyFilters() {
    leads = allLeads.where((lead) {
      if (filterStatus != null && lead.leadStatus != filterStatus) {
        return false;
      }
      if (filterDateRange != null) {
        final leadDate = DateTime.tryParse(lead.createdOn ?? '');
        if (leadDate == null) {
          return false;
        }
        if (leadDate.isBefore(filterDateRange!.start) ||
            leadDate.isAfter(filterDateRange!.end)) {
          return false;
        }
      }
      return true;
    }).toList();
    notifyListeners();
  }
}
