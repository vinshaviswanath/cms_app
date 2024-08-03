import 'package:cms/data/models/create_lead_model.dart';
import 'package:cms/domain/request/create_lead_request.dart';

abstract class CreateLeadRepository {
  Future<CreateLeadDtos?> Createlead(CreateLeadRequest createLeadRequest);
}
