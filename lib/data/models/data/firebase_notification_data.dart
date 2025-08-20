class FirebaseData {
  String type;
  int status;
  int id;
  String message;
  dynamic data;

  FirebaseData({
    required this.type,
    required this.status,
    required this.id,
    required this.message,
    required this.data,
  });

  factory FirebaseData.fromJson(Map<String, dynamic> json) => FirebaseData(
        type: json["__type"],
        status: json["Status"],
        id: json["ID"],
        message: json["Message"],
        data: json["DATA"],
      );

  Map<String, dynamic> toJson() => {
        "__type": type,
        "Status": status,
        "ID": id,
        "Message": message,
        "DATA": data,
      };
}
