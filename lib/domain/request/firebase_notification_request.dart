class FirebaseNotificationRequest {
  final String userId;
  final String firebaseToken;

  FirebaseNotificationRequest(
      {required this.userId, required this.firebaseToken});

  Map<String, dynamic> toJson() {
    return {
      "request": [
        {"Key": "type", "Value": "CMSAppAPI"},
        {"Key": "Method", "Value": "FireUpdate"},
        {"Key": "UserID", "Value": userId},
        {"Key": "FirebaseID", "Value": firebaseToken},
      ]
    };
  }
}
