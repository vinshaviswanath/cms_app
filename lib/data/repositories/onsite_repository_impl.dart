import 'package:cms/data/models/checkin_model.dart';
import 'package:cms/data/models/checkout_model.dart';
import 'package:cms/domain/repositories/onsite_repository.dart';
import 'package:cms/domain/request/checkin_request.dart';
import 'package:cms/domain/request/checkout_request.dart';

import '../data_sources/onsite_datasource.dart';

class OnsiteRepositoryImpl implements OnsiteRepository {
  OnsiteDatasource datasource;
  OnsiteRepositoryImpl(this.datasource);
  @override
  Future<CheckinDtos?> sendCheckInRequest(CheckinRequest checkinRequest) {
    return datasource.sendCheckInRequest(checkinRequest);
  }

  @override
  Future<CheckoutDtos?> sendCheckOutRequest(CheckOutRequest checkOutRequest) {
    return datasource.sendCheckOutRequest(checkOutRequest);
  }
}
