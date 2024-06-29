import 'package:cms/data/models/create_support_model.dart';
import 'package:cms/domain/request/create_support_request.dart';

abstract class CreateSupportRepository {
  Future<CreateSupportDtos?> createSupport(
      CreateSupportRequest createSupportRequest);
}
