import 'package:cms/domain/request/checkout_request.dart';

import '../../data/models/checkin_model.dart';
import '../../data/models/checkout_model.dart';
import '../request/checkin_request.dart';

abstract class OnsiteRepository {
  Future<CheckinDtos?> sendCheckInRequest(CheckinRequest checkinRequest);
  Future<CheckoutDtos?> sendCheckOutRequest(CheckOutRequest checkOutRequest);
}
