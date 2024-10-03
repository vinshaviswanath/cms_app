class Employee {
  int empID;
  String empName;

  Employee({required this.empID, required this.empName});
  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      empID: json['EmpID'],
      empName: json['EmpName'],
    );
  }
}
