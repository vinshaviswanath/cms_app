class LoginRequest {
  final String username;
  final String password;

  LoginRequest({
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'request': [
        {'Key': 'type', 'Value': 'Create_CommanLogin'},
        {'Key': 'UserType', 'Value': 'Employee'},
        {'Key': 'Username', 'Value': username},
        {'Key': 'Password', 'Value': password},
        {'Key': 'Device', 'Value': 'Mobile'},
      ]
    };
  }
}
