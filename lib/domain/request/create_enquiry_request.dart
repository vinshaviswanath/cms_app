class CreateEnquiryRequest {
  final String companyname;
  final String contactperson;
  final String contactno;
  final String email;
  final String place;
  final String serialno;
  final String remarks;
  final int productType;
  final int productname;

  CreateEnquiryRequest({
    required this.companyname,
    required this.contactperson,
    required this.contactno,
    required this.remarks,
    required this.email,
    required this.place,
    required this.serialno,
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
        {'key': 'Email', 'Value': email},
        {'Key': 'Place', 'Value': place},
        {'key': 'SerialNo', 'Value': serialno},
        {'Key': 'ProductType', 'Value': productType},
        {'Key': 'Product', 'Value': productname},
      ],
    };
  }
}
