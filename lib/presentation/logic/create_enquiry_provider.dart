import 'package:cms/data/models/create_enquiry_model.dart';
import 'package:cms/domain/repositories/create_enquiry_repository.dart';
import 'package:cms/domain/request/create_enquiry_request.dart';
import 'package:flutter/material.dart';

class CreateEnquiryProvider extends ChangeNotifier {
  final CreateEnquiryRepository repository;
  CreateEnquiryProvider({required this.repository});
  Future<CreateEnquiryDtos?> CreateEnquiry(
      CreateEnquiryRequest createEnquiryRequest) async {
    try {
      final response = await repository.CreateEnquiries(createEnquiryRequest);
      notifyListeners();
      return response;
    } catch (e) {
      print("error create Enquiry");
      throw (e);
    }
  }
}
