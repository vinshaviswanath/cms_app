import 'package:cms/data/data_sources/leave_balance_datasource.dart';
import 'package:flutter/material.dart';

class LeaveBalancesPage extends StatelessWidget {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Leave Balances'),
      ),
      body: FutureBuilder<List<LeaveBalance>>(
        future: apiService.fetchLeaveBalances(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No leave balances found'));
          }

          final leaveBalances = snapshot.data!;
          return ListView.builder(
            itemCount: leaveBalances.length,
            itemBuilder: (context, index) {
              final leaveBalance = leaveBalances[index];
              return ListTile(
                title: Text(leaveBalance.leaveType),
                subtitle: Text('Balance: ${leaveBalance.leaveBalance} days'),
              );
            },
          );
        },
      ),
    );
  }
}
