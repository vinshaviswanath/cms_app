import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/repositories/create_lead_repository.dart';
import 'package:cms/domain/request/create_leads_request.dart';
import 'package:flutter/material.dart';

class CreateLeadProvider extends ChangeNotifier {
  final CreateLeadRepository repository;
  CreateLeadProvider({required this.repository});
  Future<CreateEnquiryDtos?> Createleads(
      CreateLeadRequest createleadrequest) async {
    try {
      final response = await repository.createlead(createleadrequest);
      notifyListeners();
      return response;
    } catch (e) {
      print("error create lead");
      throw (e);
    }
  }
}
