class CreateLeadRequest {
  final String companyname;
  final String contactperson;
  final String contactno;
  final String remarks;
  final String place;
  final int productType;

  final int productname;

  CreateLeadRequest({
    required this.companyname,
    required this.contactperson,
    required this.contactno,
    required this.remarks,
    required this.place,
    required this.productType,
    required this.productname,
  });

  Map<String, dynamic> toJson(int userId) {
    return {
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'CreateLead'},
        {'Key': 'UserID', 'Value': userId.toString()},
        {'Key': 'CompanyName', 'Value': companyname},
        {'Key': 'ContactPerson', 'Value': contactperson},
        {'Key': 'ContactNumber', 'Value': contactno},
        {'Key': 'Place', 'Value': place},
        {'key': 'Remarks', 'Value': remarks},
        {'Key': 'ProductType', 'Value': 0},
        {'Key': 'Product', 'Value': 0},
      ],
    };
  }
}
