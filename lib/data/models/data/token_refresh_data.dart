class TokenRefreshData {
  String? token;
  String? tokenExpiry;

  TokenRefreshData({
    this.token,
    this.tokenExpiry,
  });

  factory TokenRefreshData.fromJson(Map<String, dynamic> json) =>
      TokenRefreshData(
        token: json["Token"],
        tokenExpiry: json["TokenExpiry"],
      );

  Map<String, dynamic> toJson() => {
        "Token": token,
        "TokenExpiry": tokenExpiry,
      };
}
