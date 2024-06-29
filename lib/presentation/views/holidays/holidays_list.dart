import 'package:cms/data/data_sources/holidays_list_datasource.dart';
import 'package:flutter/material.dart';

class HolidaysPage extends StatelessWidget {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Holidays 2024'),
      ),
      body: FutureBuilder<List<Holiday>>(
        future: apiService.fetchHolidays(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No holidays found'));
          }

          final holidays = snapshot.data!;
          return ListView.builder(
            itemCount: holidays.length,
            itemBuilder: (context, index) {
              final holiday = holidays[index];
              return ListTile(
                title: Text(holiday.reason),
                subtitle: Text(holiday.date),
              );
            },
          );
        },
      ),
    );
  }
}
