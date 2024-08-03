import 'package:cms/data/models/create_support_model.dart';
import 'package:cms/domain/repositories/create_support_repository.dart';
import 'package:cms/domain/request/create_support_request.dart';
import 'package:flutter/foundation.dart';

class CreateSupportProvider extends ChangeNotifier {
  final CreateSupportRepository repository;
  CreateSupportProvider({required this.repository});
  Future<CreateSupportDtos?> createSupport(
      CreateSupportRequest createsupportRequest) async {
    try {
      final response = await repository.createSupport(createsupportRequest);
      notifyListeners();
      return response;
    } catch (e) {
      print("error create support");
      throw (e);
    }
  }
}
