import 'package:cms/data/models/data/applied_leaves_data.dart';

class AppliedLeavesEntities {
  String? type;
  int? status;
  int? id;
  String? message;
  List<AppliedLeavesData>? data;

  AppliedLeavesEntities({
    this.type,
    this.status,
    this.id,
    this.message,
    this.data,
  });
}
