import 'package:cms/data/models/create_lead_model.dart';
import 'package:cms/domain/repositories/create_lead_repository.dart';
import 'package:cms/domain/request/create_lead_request.dart';
import 'package:flutter/material.dart';

class CreateLeadProvider extends ChangeNotifier {
  final CreateLeadRepository repository;
  CreateLeadProvider({required this.repository});
  Future<CreateLeadDtos?> Createlead(
      CreateLeadRequest createLeadRequest) async {
    try {
      final response = await repository.Createlead(createLeadRequest);
      notifyListeners();
      return response;
    } catch (e) {
      print("error create lead");
      throw (e);
    }
  }
}
