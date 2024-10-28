class ResetPasswordData {
  String? id;
  String? title;
  String? firstName;
  String? email;

  ResetPasswordData({
    this.id,
    this.title,
    this.firstName,
    this.email,
  });

  factory ResetPasswordData.fromJson(Map<String, dynamic> json) =>
      ResetPasswordData(
        id: json["ID"],
        title: json["Title"],
        firstName: json["FirstName"],
        email: json["Email"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Title": title,
        "FirstName": firstName,
        "Email": email,
      };
}
