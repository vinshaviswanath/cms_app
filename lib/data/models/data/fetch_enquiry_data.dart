class FetchEnquiryData {
  int? slno;
  String? companyName;
  String? contactPerson;
  String? contactNo;
  String? place;
  int? productTypeId;
  int? productId;
  String? leadStatus;
  dynamic allocatedTo;
  dynamic allocatedOn;
  String? remarks;
  String? createdOn;
  dynamic productName;
  String? productType;

  FetchEnquiryData({
    this.slno,
    this.companyName,
    this.contactPerson,
    this.contactNo,
    this.place,
    this.productTypeId,
    this.productId,
    this.leadStatus,
    this.allocatedTo,
    this.allocatedOn,
    this.remarks,
    this.createdOn,
    this.productName,
    this.productType,
  });

  factory FetchEnquiryData.fromJson(Map<String, dynamic> json) =>
      FetchEnquiryData(
        slno: json["Slno"],
        companyName: json["CompanyName"],
        contactPerson: json["ContactPerson"],
        contactNo: json["ContactNo"],
        place: json["Place"],
        productTypeId: json["ProductTypeID"],
        productId: json["ProductID"],
        leadStatus: json["LeadStatus"],
        allocatedTo: json["AllocatedTo"],
        allocatedOn: json["AllocatedOn"],
        remarks: json["Remarks"],
        createdOn: json["CreatedOn"],
        productName: json["ProductName"],
        productType: json["ProductType"],
      );

  Map<String, dynamic> toJson() => {
        "Slno": slno,
        "CompanyName": companyName,
        "ContactPerson": contactPerson,
        "ContactNo": contactNo,
        "Place": place,
        "ProductTypeID": productTypeId,
        "ProductID": productId,
        "LeadStatus": leadStatus,
        "AllocatedTo": allocatedTo,
        "AllocatedOn": allocatedOn,
        "Remarks": remarks,
        "CreatedOn": createdOn,
        "ProductName": productName,
        "ProductType": productType,
      };
}
