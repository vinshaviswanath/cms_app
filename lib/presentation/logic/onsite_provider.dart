import 'package:cms/domain/repositories/onsite_repository.dart';
import 'package:flutter/material.dart';

import '../../data/models/checkin_model.dart';
import '../../data/models/checkout_model.dart';
import '../../domain/request/checkin_request.dart';
import '../../domain/request/checkout_request.dart';

class OnsiteProvider extends ChangeNotifier {
  final OnsiteRepository repository;
  OnsiteProvider({required this.repository});

  Future<CheckinDtos?> sendCheckInRequest(CheckinRequest checkinRequest) async {
    try {
      final checkinresponse =
          await repository.sendCheckInRequest(checkinRequest);

      notifyListeners();
      return checkinresponse;
    } catch (e) {}
    return null;
  }

  Future<CheckoutDtos?> sendCheckOutRequest(
      CheckOutRequest checkOutRequest) async {
    try {
      final checkoutresponse =
          await repository.sendCheckOutRequest(checkOutRequest);
      notifyListeners();
      return checkoutresponse;
    } catch (e) {
      return null;
    }
  }
}
