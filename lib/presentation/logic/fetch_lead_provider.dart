import 'package:flutter/material.dart';

import '../../data/models/fetch_lead_model.dart';
import '../../domain/repositories/fetch_lead_repositories.dart';

class FetchLeadProvider with ChangeNotifier {
  final FetchLeadRepository repository;
  FetchLeadProvider({required this.repository});

  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  String statusMessage = '';
  FetchLeadDtos? _lead;
  FetchLeadDtos? get lead => _lead;

  Future<FetchLeadDtos?> fetchLeads() async {
    try {
      final fetchedLeads = await repository.fetchLeads(page, 15);
      _lead = fetchedLeads;
      notifyListeners();

      return fetchedLeads;
    } catch (e) {
      statusMessage = 'Error fetching leads: $e';
      throw (e);
    }
  }
}
