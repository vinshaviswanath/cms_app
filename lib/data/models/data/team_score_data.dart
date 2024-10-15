class TeamScoreData {
  int? empId;
  String? name;
  String? info;
  int? perc;
  String? desg;

  TeamScoreData({this.empId, this.name, this.info, this.perc, this.desg});

  factory TeamScoreData.fromJson(Map<String, dynamic> json) => TeamScoreData(
        empId: json["EmpID"],
        name: json["Name"],
        info: json["Info"],
        perc: json["Perc"],
        desg: json["Designation"],
      );

  Map<String, dynamic> toJson() => {
        "EmpID": empId,
        "Name": name,
        "Info": info,
        "Perc": perc,
        "Designation": desg,
      };
}
