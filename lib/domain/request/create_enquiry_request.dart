class CreateEnquiryRequest {
  final String companyname;
  final String contactperson;
  final String contactno;
  final String remarks;
  final int productType;
  final int productname;

  CreateEnquiryRequest({
    required this.companyname,
    required this.contactperson,
    required this.contactno,
    required this.remarks,
    required this.productType,
    required this.productname,
  });

  Map<String, dynamic> toJson(int userId) {
    return {
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'CreateEnquiry'},
        {'Key': 'UserID', 'Value': userId.toString()},
        {'Key': 'CompanyName', 'Value': companyname},
        {'Key': 'ContactPerson', 'Value': contactperson},
        {'Key': 'ContactNumber', 'Value': contactno},
        {'key': 'Remarks', 'Value': remarks},
        {'Key': 'ProductType', 'Value': 0},
        {'Key': 'Product', 'Value': 0},
      ],
    };
  }
}
