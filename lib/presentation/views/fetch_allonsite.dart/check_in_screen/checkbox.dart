// import 'package:flutter/material.dart';

// import '../../../../data/data_sources/profil_allonsite_datasource.dart';

// class CheckBox extends StatefulWidget {
//   const CheckBox({super.key});

//   @override
//   State<CheckBox> createState() => _CheckBoxState();
// }

// class _CheckBoxState extends State<CheckBox> {
//     late List<Employee> employees;
  
//   @override
//   Widget build(BuildContext context) {
//       List<bool> _isCheckedList = List<bool>.filled(employees.length, false);
//          int index = employees.indexOf(employees\);
     
//     return   SizedBox(
//                         width: 14,
//                         height: 13,
//                         child: Checkbox(
//                           value: _isCheckedList[index],
//                           onChanged: (bool? value) {
//                             setState(() {
//                               _isCheckedList[index] = value ?? false;
//                               if (_isCheckedList[index]) {
//                                 if (!_checkedEmployeeIds
//                                     .contains(employee.empID)) {
//                                   _checkedEmployeeIds.add(employee.empID);
//                                 }
//                               } else {
//                                 // Remove the ID when unchecked
//                                 _checkedEmployeeIds.remove(employee.empID);
//                               }

//                               print(
//                                   'Checked IDs.........: $_checkedEmployeeIds');
//                             });
//                           },
//                           activeColor: Colors.blue,
//                           checkColor: Colors.white,
//                         ),
//                       );
//   }
// }