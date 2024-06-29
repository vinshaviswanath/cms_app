class CreateLeadRequest {
  final String companyname;
  final String contactperson;
  final String contactno;
  final String remarks;

  CreateLeadRequest({
    required this.companyname,
    required this.contactperson,
    required this.contactno,
    required this.remarks,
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
        {'key': 'Remarks', 'Value': remarks},
        {'Key': 'ProductType', 'Value': '1'},
        {'Key': 'Product', 'Value': '0'},
      ],
    };
  }
}
