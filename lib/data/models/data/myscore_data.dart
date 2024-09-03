class MyScoreData {
  int? empId;
  String? name;
  String? info;
  int? perc;

  MyScoreData({
    this.empId,
    this.name,
    this.info,
    this.perc,
  });

  factory MyScoreData.fromJson(Map<String, dynamic> json) => MyScoreData(
        empId: json["EmpID"],
        name: json["Name"],
        info: json["Info"],
        perc: json["Perc"],
      );

  Map<String, dynamic> toJson() => {
        "EmpID": empId,
        "Name": name,
        "Info": info,
        "Perc": perc,
      };
}
