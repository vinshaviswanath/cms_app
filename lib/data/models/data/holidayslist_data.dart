class HolidaysListData {
  int? id;
  String? date;
  String? reason;

  HolidaysListData({
    this.id,
    this.date,
    this.reason,
  });

  factory HolidaysListData.fromJson(Map<String, dynamic> json) =>
      HolidaysListData(
        id: json["ID"],
        date: json["Date"],
        reason: json["Reason"],
      );

  Map<String, dynamic> toJson() => {
        "ID": id,
        "Date": date,
        "Reason": reason,
      };
}
