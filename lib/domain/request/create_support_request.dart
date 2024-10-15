class CreateSupportRequest {
  final String companyname;
  final String contactperson;
  final String contactno;
  final String place;
  final String problem;
  final String productType;

  CreateSupportRequest({
    required this.companyname,
    required this.contactperson,
    required this.contactno,
    required this.place,
    required this.problem,
    required this.productType,
  });

  Map<String, dynamic> toJson(int userId) {
    return {
      'request': [
        {'Key': 'type', 'Value': 'CMSAppAPI'},
        {'Key': 'Method', 'Value': 'CreateSupport'},
        {'Key': 'UserID', 'Value': userId.toString()},
        {'Key': 'CompanyName', 'Value': companyname},
        {'Key': 'ContactPerson', 'Value': contactperson},
        {'Key': 'ContactNumber', 'Value': contactno},
        {'Key': 'Place', 'Value': place},
        {'Key': 'Problem', 'Value': problem},
        {"Key": "Product", "Value": productType}
      ],
    };
  }
}
