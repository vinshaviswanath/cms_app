class FetchsupportData {
  int? slno;
  String? companyName;
  String? contactPerson;
  String? contactNumber;
  String? place;
  String? problem;
  String? supportStatus;
  dynamic allocatedTo;
  dynamic allocatedOn;
  String? createdOn;
  String? product;
  String? Solution;

  FetchsupportData({
    this.slno,
    this.companyName,
    this.contactPerson,
    this.contactNumber,
    this.place,
    this.problem,
    this.supportStatus,
    this.allocatedTo,
    this.allocatedOn,
    this.createdOn,
    this.product,
    this.Solution,
  });
  factory FetchsupportData.fromJson(Map<String, dynamic> json) =>
      FetchsupportData(
        slno: json["Slno"],
        companyName: json["CompanyName"],
        contactPerson: json["ContactPerson"],
        contactNumber: json["ContactNumber"],
        place: json["Place"],
        problem: json["Problem"],
        supportStatus: json["SupportStatus"],
        allocatedTo: json["AllocatedTo"],
        allocatedOn: json["AllocatedOn"],
        createdOn: json["CreatedOn"],
        product: json["Product"],
        Solution: json["Solution"],
      );

  Map<String, dynamic> toJson() => {
        "Slno": slno,
        "CompanyName": companyName,
        "ContactPerson": contactPerson,
        "ContactNumber": contactNumber,
        "Place": place,
        "Problem": problem,
        "SupportStatus": supportStatus,
        "AllocatedTo": allocatedTo,
        "AllocatedOn": allocatedOn,
        "CreatedOn": createdOn,
        "Product": product,
        "Solution": Solution,
      };
}
