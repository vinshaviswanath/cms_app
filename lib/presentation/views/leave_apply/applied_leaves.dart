// import 'package:cms/data/data_sources/applied_leaves_datasource.dart';
// import 'package:cms/data/models/applied_leaves_model.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';

// class AppliedLeavesPage extends StatefulWidget {
//   @override
//   _AppliedLeavesPageState createState() => _AppliedLeavesPageState();
// }

// class _AppliedLeavesPageState extends State<AppliedLeavesPage> {
//   late AppliedLeavesDatasource _apiService;
//   AppliedLeavesDtos?
//       _leaveResponse; // Fixed type from AppliedLeavesDtos to AppliedLeavesResponse
//   bool _isLoading = false;
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _apiService = AppliedLeavesDatasource();
//     appliedleaves();
//   }

//   Future<void> appliedleaves() async {
//     setState(() {
//       _isLoading = true;
//       _error = null;
//     });
//     try {
//       final firstDayOfMonth =
//           DateTime(DateTime.now().year, DateTime.now().month, 1);
//       final lastDayOfMonth =
//           DateTime(DateTime.now().year, DateTime.now().month + 1, 0);

//       final response = await _apiService.appliedleaves(
//         DateFormat('yyyy-MM-dd').format(firstDayOfMonth),
//         DateFormat('yyyy-MM-dd').format(lastDayOfMonth),
//       );
//       setState(() {
//         print("Leave data received: ${_leaveResponse?.data}");
//       });
//     } catch (e) {
//       setState(() {
//         _error = e.toString();
//         print("Error fetching leaves: $_error");
//       });
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color(0xFFF2F5FC),
//         title: Text(
//           'Applied Leaves',
//           style: GoogleFonts.raleway(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: Color(0xFF3D3E8A),
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : _error != null
//               ? Center(
//                   child: Text('Error: $_error',
//                       style: TextStyle(color: Colors.red)))
//               : _leaveResponse != null && _leaveResponse?.data != null
//                   ? ListView.builder(
//                       itemCount: _leaveResponse!.data!.length,
//                       itemBuilder: (context, index) {
//                         final leave = _leaveResponse!.data![index];
//                         return ListTile(
//                           leading: Icon(
//                             leave.status == 'Approved'
//                                 ? Icons.check_circle
//                                 : Icons.error,
//                             color: leave.status == 'Approved'
//                                 ? Colors.green
//                                 : Colors.red,
//                           ),
//                           title: Text(leave.leaveStartDate ?? 'No Start Date'),
//                           subtitle: Text(
//                             'Reason: ${leave.reason ?? 'No Reason'}',
//                             style: TextStyle(fontSize: 14),
//                           ),
//                           trailing: Text(
//                             leave.status ?? 'No Status',
//                             style: TextStyle(
//                               color: leave.status == 'Approved'
//                                   ? Colors.green
//                                   : Colors.red,
//                             ),
//                           ),
//                         );
//                       },
//                     )
//                   : Center(child: Text('No leaves available')),
//     );
//   }
// }
